module Go

import Data.SortedMap

Dictionary : Type

%foreign "helm:get"
get : Dictionary -> String -> a

%foreign "helm:hasKey"
hasKey : Dictionary -> String -> Bool

%foreign "helm:set"
set : (1 _ : Dictionary) -> String -> Object -> Dictionary

List : Type

%foreign "helm:append"
append : List -> Object -> List

data Number =
  Integral Int |
  Floating Double

data Object =
  Dictionary Dictionary |
  List List |
  Number Number |
  Boolean Boolean |
  String String
