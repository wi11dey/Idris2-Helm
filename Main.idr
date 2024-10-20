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
mustache components = "{{- \{unwords components} -}}" where

define : Name -> Writer (List String) String -> String
define name body = 
  let (last, init) = runWriter body in
  unlines [
    mustache ["define", quote $ helmName name],
    unlines init,
    last,
    mustache ["end"]
  ]

convertVar : AVar -> String
convertVar (ALocal i) = "$x\{show i}"
convertVar ANull = "false"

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
convertOp (Cast StringType IntType) = "string"
convertOp (Cast CharType IntType) = "atoi"
convertOp (Cast _ DoubleType) = "float64"
convertOp Crash = "fail"
convertOp op = " /* UNIMPLEMENTED!! \{show op} */ "

convertFileContext : FC -> String
convertFileContext EmptyFC = ""
convertFileContext fc = " /* \{show fc} */ "

convert : ANF -> Writer (List String) String
convert (AV fc var) = pure $ convertFileContext fc ++ convertVar var
convert (ALet fc varIndex value body) = do
  value' <- convert value
  tell [mustache ["$x\{show varIndex} := " ++ value']]
  convert body
convert (AOp fc _ op args) = pure $ unwords $ convertOp op :: toList (map convertVar args)
convert (APrimVal fc constant) = pure $ convertFileContext fc ++ convertConstant constant
convert (AAppName fc _ name args) = pure
  $ convertFileContext fc
  ++ "(include \"\{helmName name}\" (dict \"args\" (list \{vars}) \"root\" (get . \"root\")))"
  where
    vars : String
    vars = unwords $ map convertVar args
-- TODO(wdey)
convert anf = pure $ " /* UNIMPLEMENTED!! \{show anf} */ "

convertDefinition : (Name, ANFDef) -> String
convertDefinition (name, (MkAFun args expr)) = define name $ do
  tell [mustache ["$args := get . \"args\""]]
  let
    assignArg : Int -> Writer (List String) ()
    assignArg i = tell [mustache ["$x\{show i} := (index $args \{show i})"]]
  traverse_ assignArg args
  last <- convert expr
  pure $ mustache ["toYaml", last]
convertDefinition (name, (MkAError expr)) = define name $ do
  last <- convert expr
  pure $ mustache ["fail", last]
convertDefinition _ = ""

compile : Ref Ctxt Defs -> Ref Syn SyntaxInfo -> (tmpDir : String) -> (execDir : String) -> ClosedTerm -> (outputFile : String) -> Core (Maybe String)
compile syn defs tempDir outputDir term outputFile = do
  compileData <- getCompileData False ANF term
  coreLift $ putStrLn 
    $ unlines
    $ map (\(a, b) => show a ++ "=" ++ show b)
    $ compileData.anf
  let templates = map convertDefinition compileData.anf
  let outputPath = outputDir </> outputFile
  writeFile outputPath $ unlines templates
  pure $ Just outputPath

execute : Ref Ctxt Defs -> Ref Syn SyntaxInfo -> (execDir : String) -> ClosedTerm -> Core ()
execute defs syn dir term = do coreLift $ putStrLn "Maybe in an hour."

main : IO ()
main = mainWithCodegens [("helm", MkCG compile execute Nothing Nothing)]
