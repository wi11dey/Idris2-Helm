import Core.Context
import Compiler.Common
import Compiler.LambdaLift
import Idris.Driver
import Idris.Syntax

directive : [String] -> String
directive components = "{{- \{joined} -}}" where
  joined = join " " components

-- convertDefinition : LiftedDef -> String
-- convertDefinition a = 

compile syn defs tempDir outputDir term outputFile = do
  compileData <- getCompileData False Lifted term
  coreLift $ putStrLn "Maybe in an hour."
  -- let templates = map toTemplate compileData.lambdaLifted where
  --   toTemplate = []
  -- pure $ join "\n" templates ++ "\n"

execute defs syn dir term = do coreLift $ putStrLn "Maybe in an hour."

main = mainWithCodegens [("helm", MkCG compile execute Nothing Nothing)]
