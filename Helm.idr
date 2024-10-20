module Helm

%foreign "helm:lookup"
rawLookup : (apiVersion : String) -> (kind : String) -> (ns : String) -> (name : String) -> String

lookup : Resource r => (ns : String) -> (name : String) -> r
lookup

record Release where
  Name : String
  Namespace : String
  IsUpgrade : Boolean
  IsInstall : Boolean
  Revision : Int
  Service : String

%runElab derive Release [FromObject]

%foreign "helm:Release"
rawRelease : Object

release : Release
release = fromObject rawRelease

%foreign "helm:root"
helmChart : String -> IO ()
