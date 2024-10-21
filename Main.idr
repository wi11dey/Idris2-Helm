import Compiler.ANF
import Compiler.Common
import Control.Monad.Identity
import Control.Monad.Writer
import Core.Context
import Data.String
import Data.String.Extra
import Data.Vect
import Idris.Driver
import Idris.Syntax
import Libraries.Utils.Path

quote : String -> String
quote s = "\"\{s}\""

helmName : Name -> String
helmName = show

mustache : List String -> String
mustache components = "{{- \{unwords components} -}}"

indentLine : String -> String
indentLine = ("  " ++)

indentBlock : Writer (List String) a -> Writer (List String) a
indentBlock block = pass $ do
  value <- block
  pure (value, map indentLine)

call : String -> List String -> String
call f args = "(\{unwords $ f :: args})"

dict : List (String, String) -> String
dict entries = call "dict" $ map entry entries where
  entry : (String, String) -> String
  entry (key, value) = unwords [quote key, value]

assign : (lhs : String) -> (rhs : String) -> Writer (List String) ()
assign lhs rhs = tell [mustache [lhs, ":=", rhs]]

local : Int -> String -> Writer (List String) ()
local i value = assign "$x\{show i}" value

branches : List (String, Writer (List String) String) -> Writer (List String) String
branches b = do
  let result = "$result"
  traverse_ (branch result) b
  tell [mustache ["end"]]
  pure result
  where
    branch : (result : String) -> (String, Writer (List String) String) -> Writer (List String) ()
    branch result (condition, body) = do
      tell [mustache [condition]]
      value <- indentBlock body
      indentBlock $ assign result value
      pure ()

define : Name -> Writer (List String) String -> String
define name body = 
  let (last, init) = runWriter $ indentBlock body in
  unlines [
    mustache ["define", quote $ helmName name],
    unlines init,
    indentLine $ mustache [last],
    mustache ["end"]
  ]

convertConstant : Constant -> String
convertConstant WorldVal = "0"
convertConstant (PrT Int64Type) = "int64"
convertConstant (PrT Bits64Type) = "int64"
convertConstant (PrT DoubleType) = "float64"
convertConstant (PrT StringType) = "string"
convertConstant (PrT CharType) = "string"
convertConstant (PrT _) = "int"
convertConstant c = show c

-- TODO(wdey): Inline so can use arg names as well
convertOp : {0 arity : Nat} -> PrimFn arity -> String
convertOp (Add _) = "add"
convertOp (Sub _) = "sub"
convertOp (Mul _) = "mul"
convertOp (Div _) = "div"
convertOp (Mod _) = "mod"
convertOp (Neg _) = "mul -1"
convertOp (LT _) = "lt"
convertOp (LTE _) = "le"
convertOp (EQ _) = "eq"
convertOp (GTE _) = "ge"
convertOp (GT _) = "gt"
convertOp StrLength = "len"
convertOp StrHead = "substr 0 1"
convertOp StrTail = "trunc -1"
convertOp StrCons = "print"
convertOp StrAppend = "append"
convertOp StrSubstr = "substr"
convertOp DoubleCeiling = "ceil"
convertOp DoubleFloor = "floor"
convertOp (Cast StringType IntType) = "atoi"
convertOp (Cast CharType IntType) = "atoi"
convertOp (Cast _ DoubleType) = "float64"
convertOp (Cast IntType StringType) = "printf \"%d\""
convertOp Crash = "fail"
convertOp op = " /* UNIMPLEMENTED!! \{show op} */ "

convertVar : AVar -> String
convertVar (ALocal i) = "$x\{show i}"
convertVar ANull = "false"

convertArgs : List AVar -> String
convertArgs args = call "list" $ map convertVar args

convertFileContext : FC -> String
convertFileContext EmptyFC = ""
convertFileContext fc = " /* \{show fc} */ "

convert : ANF -> Writer (List String) String
convert (AV fc var) = pure $ convertFileContext fc ++ convertVar var
convert (ALet fc varIndex value body) = do
  value' <- convert value
  local varIndex value'
  convert body
convert (AOp fc _ op args) = pure
  $ convertFileContext fc
  ++ unwords (convertOp op :: toList (map convertVar args))
convert (APrimVal fc constant) = pure $ convertFileContext fc ++ convertConstant constant
convert (AAppName fc _ name args) = pure $ convertFileContext fc ++ call "fromYaml" [
  call "include" [
    quote $ helmName name,
    dict [
      ("args", convertArgs args),
      ("root", call "get" [".", quote "root"])
    ]
  ]
]
convert (AUnderApp fc name missing args) = pure $ convertFileContext fc ++ dict [
  ("template", quote $ helmName name),
  ("nargs", show $ (length args) + missing),
  ("args", convertArgs args)
]
convert (AApp fc _ closure arg) = do
  tell ["""
  {{- $newArgs := append (get \{convertVar closure} "args") \{convertVar arg} -}}
  {{- if eq (len $newArgs) (get \{convertVar closure} "nargs") -}}
    {{- $applied := include (get \{convertVar closure} "template") (dict "args" $newArgs "root" (get . "root")) | fromYaml -}}
  {{- else -}}
    {{- $applied := mustDeepCopy \{convertVar closure} -}}
    {{- $_ := set $applied "args" $newArgs -}}
  {{- end -}}
"""]
  pure "$applied"
-- TODO(wdey)
convert anf = pure $ " /* UNIMPLEMENTED!! \{show anf} */ "

convertDefinition : (Name, ANFDef) -> String
convertDefinition (name, (MkAFun args expr)) = define name $ do
  let argsVar = "$args"
  assign argsVar $ call "get" [".", quote "args"]
  let
    assignArg : Int -> Writer (List String) ()
    assignArg i = local i $ call "index" [argsVar, show i]
  traverse_ assignArg args
  last <- convert expr
  pure $ "toYaml " ++ last
convertDefinition (name, (MkAError expr)) = define name $ do
  last <- convert expr
  pure $ "fail " ++ last
convertDefinition _ = ""

compile : Ref Ctxt Defs -> Ref Syn SyntaxInfo -> (tmpDir : String) -> (execDir : String) -> ClosedTerm -> (outputFile : String) -> Core (Maybe String)
compile syn defs tempDir outputDir term outputFile = do
  compileData <- getCompileData False ANF term
  let templates = map convertDefinition compileData.anf
  let outputPath = outputDir </> outputFile
  writeFile outputPath $ unlines templates
  pure $ Just outputPath

execute : Ref Ctxt Defs -> Ref Syn SyntaxInfo -> (execDir : String) -> ClosedTerm -> Core ()
execute defs syn dir term = do coreLift $ putStrLn "Maybe in an hour."

main : IO ()
main = mainWithCodegens [("helm", MkCG compile execute Nothing Nothing)]
