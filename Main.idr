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

%hide Libraries.Data.PosMap.infixr.(<|)

quote : String -> String
quote s = "\"\{s}\""

helmName : Name -> String
helmName = show

mustache : List String -> String
mustache components = "{{- \{unwords components} -}}"

emit : List String -> Writer (List String) ()
emit components = tell [mustache components]

indentLine : String -> String
indentLine = ("  " ++)

indent : Writer (List String) a -> Writer (List String) a
indent body = pass $ do
  value <- body
  pure (value, map indentLine)

(<|) : String -> List String -> String
(<|) f args = "(\{unwords $ f :: args})"

infixr 4 <|

dict : List (String, String) -> String
dict entries = "dict" <| map entry entries where
  entry : (String, String) -> String
  entry (key, value) = unwords [quote key, value]

assign : (lhs : String) -> (rhs : String) -> Writer (List String) ()
assign lhs rhs = emit [lhs, ":=", rhs]

local : Int -> String -> Writer (List String) ()
local i value = assign "$x\{show i}" value

capture : String -> Writer (List String) String -> Writer (List String) ()
capture var = (>>= assign var)

branches : List (String, Writer (List String) String) -> Maybe (Writer (List String) String) -> Writer (List String) String
branches [] Nothing = pure ""
branches [] (Just els) = els
branches ((condition, body) :: rest) els = do
  let result = "$result"
  emit ["if", condition]
  indent $ capture result body
  for_ rest $ \(condition', body') => do
    emit ["else", "if", condition']
    indent $ capture result body'
  case els of
    Just els' => do
      emit ["else"]
      indent $ capture result els'
    Nothing => pure ()
  emit ["end"]
  pure result

define : Name -> Writer (List String) String -> String
define name body = 
  let (last, init) = runWriter $ indent body in
  unlines [
    mustache ["define", quote $ helmName name],
    unlines init,
    indentLine $ mustache [last],
    mustache ["end"]
  ]

include : (templateName : String) -> (args : String) -> String
include templateName args = "fromYaml" <| ["include" <| [
  templateName,
  dict [
    ("args", args),
    ("root", "get" <| [".", quote "root"])
  ]
]]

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
convertArgs args = "list" <| convertVar <$> args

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
  ++ (convertOp op <| toList (convertVar <$> args))
convert (APrimVal fc constant) = pure $ convertFileContext fc ++ convertConstant constant
convert (AAppName fc _ name args) = pure
  $ convertFileContext fc
  ++ include (quote $ helmName name) (convertArgs args)
convert (AUnderApp fc name missing args) = pure $ convertFileContext fc ++ dict [
  ("template", quote $ helmName name),
  ("nargs", show $ (length args) + missing),
  ("args", convertArgs args)
]
convert (AApp fc _ closure arg) = do
  let var = convertVar closure
  let
    field : String -> String
    field f = "get" <| [var, quote f]
  let newArgs = "$newArgs"
  assign newArgs $ "append" <| [field "args", convertVar arg]
  branches
    [(
      "eq" <| ["len" <| [newArgs], field "nargs"],
      pure $ include (field "template") newArgs
    )]
    (Just $ pure $ "set" <| ["mustDeepCopy" <| [var], quote "args", newArgs])
convert (AConstCase fc var cases deflt) = branches
  (cases <&> \(MkAConstAlt const body) => ("eq" <| [convertConstant const], convert body))
  (deflt <&> convert)
-- TODO(wdey)
convert anf = pure $ " /* UNIMPLEMENTED!! \{show anf} */ "

convertDefinition : (Name, ANFDef) -> String
convertDefinition (name, (MkAFun arguments expr)) = define name $ do
  let args = "$args"
  assign args $ "get" <| [".", quote "args"]
  for_ arguments $ \i =>
    local i $ "index" <| [args, show i]
  last <- convert expr
  pure $ "toYaml " ++ last
convertDefinition (name, (MkAError expr)) = define name $ do
  last <- convert expr
  pure $ "fail " ++ last
convertDefinition _ = ""

compile : Ref Ctxt Defs -> Ref Syn SyntaxInfo -> (tmpDir : String) -> (execDir : String) -> ClosedTerm -> (outputFile : String) -> Core (Maybe String)
compile syn defs tempDir outputDir term outputFile = do
  compileData <- getCompileData False ANF term
  let templates = convertDefinition <$> compileData.anf
  let outputPath = outputDir </> outputFile
  writeFile outputPath $ unlines templates
  pure $ Just outputPath

execute : Ref Ctxt Defs -> Ref Syn SyntaxInfo -> (execDir : String) -> ClosedTerm -> Core ()
execute defs syn dir term = do coreLift $ putStrLn "Maybe in an hour."

main : IO ()
main = mainWithCodegens [("helm", MkCG compile execute Nothing Nothing)]
