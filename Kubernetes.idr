module Kubernetes 

%foreign "helm:toYaml"
toYaml : Object -> String

%foreign "helm:fromYaml"
fromYaml : String -> Object

%foreign "helm:fromJson"
fromJson : String -> Object

record Metadata where
  constructor NewMetadata
  name : String
  generateName : Maybe String
  creationTimestamp : Maybe String
  resourceVersion : Maybe String
  annotations : SortedMap String String
  labels : SortedMap String String

%elab derive Metadata [FromObject, Conjure]

export
interface HasVersion t where
  (.apiVersion) : t -> String

export
interface HasVersion t => HasMetadata t where
  (.metadata) : t -> Metadata

export 
interface HasMetadata t => Resource t spec status where
  (.spec) : t -> spec
  (.status) : t -> status

record PodSpec where
  constructor NewPodSpec

interface HasMetadata t => PersistentVolumeClaim where
  constructor NewPersistentVolumeClaim

record StatefulSetSpec where
  constructor NewStatefulSetSpec

StatefulSetStatus : Type

StatefulSet = Resource StatefulSetSpec StatefulSetStatus
