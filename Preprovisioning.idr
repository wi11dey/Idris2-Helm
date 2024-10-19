module Preprovisioning

import Kubernetes

Zone = String

podNames : StatefulSet -> [String]
podNames sts = [
  "\{sts.metadata.name}-\{show ordinal}" |
  ordinal <- [0..(sts.spec.replicas - 1)]
]

pvcs : StatefulSet -> [PersistentVolumeClaim]
pvcs sts = [
  { 
    metdata.name := "\{volumeClaimTemplate.metadata.name}-\{podName}" 
  } volumeClaimTemplate |
  volumeClaimTemplate <- sts.spec.volumeClaimTemplates,
  podName <- podNames sts
]

getCurrentZone : (podName : String) -> [PersistentVolumeClaim] -> Maybe Zone
getCurrentZone podName pvcs =

preprovision : StatefulSet -> ([PersistentVolumeClaim], )
preprovision sts =
  let existingPvcs = 
  let zones = availabilityZones Values.apollo.environment.infrastructureProvider in
  let pods = podNames sts in
  let pvcs = pvcNames sts in
  map pods
  (pvcs sts, )
