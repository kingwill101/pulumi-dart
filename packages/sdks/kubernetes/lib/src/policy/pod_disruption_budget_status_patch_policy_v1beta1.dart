// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// PodDisruptionBudgetStatus represents information about the status of a PodDisruptionBudget. Status may trail the actual state of a system.
class const PodDisruptionBudgetStatusPatchPolicyV1beta1({
  /// current number of healthy pods
  final pulumi.Input<int?>? currentHealthy,

  /// minimum desired number of healthy pods
  final pulumi.Input<int?>? desiredHealthy,

  /// DisruptedPods contains information about pods whose eviction was processed by the API server eviction subresource handler but has not yet been observed by the PodDisruptionBudget controller. A pod will be in this map from the time when the API server processed the eviction request to the time when the pod is seen by PDB controller as having been marked for deletion (or after a timeout). The key in the map is the name of the pod and the value is the time when the API server processed the eviction request. If the deletion didn't occur and a pod is still there it will be removed from the list automatically by PodDisruptionBudget controller after some time. If everything goes smooth this map should be empty for the most of the time. Large number of entries in the map may indicate problems with pod deletions.
  final pulumi.Input<Map<String, String>?>? disruptedPods,

  /// Number of pod disruptions that are currently allowed.
  final pulumi.Input<int?>? disruptionsAllowed,

  /// total number of pods counted by this disruption budget
  final pulumi.Input<int?>? expectedPods,

  /// Most recent generation observed when updating this PDB status. PodDisruptionsAllowed and other status information is valid only if observedGeneration equals to PDB's object generation.
  final pulumi.Input<int?>? observedGeneration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentHealthy': ?currentHealthy,
      'desiredHealthy': ?desiredHealthy,
      'disruptedPods': ?disruptedPods,
      'disruptionsAllowed': ?disruptionsAllowed,
      'expectedPods': ?expectedPods,
      'observedGeneration': ?observedGeneration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentHealthy: pulumi.decodeOptionalInput(
        map['currentHealthy'],
        pulumi.decodeInt,
      ),
      desiredHealthy: pulumi.decodeOptionalInput(
        map['desiredHealthy'],
        pulumi.decodeInt,
      ),
      disruptedPods: pulumi.decodeOptionalInput(
        map['disruptedPods'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      disruptionsAllowed: pulumi.decodeOptionalInput(
        map['disruptionsAllowed'],
        pulumi.decodeInt,
      ),
      expectedPods: pulumi.decodeOptionalInput(
        map['expectedPods'],
        pulumi.decodeInt,
      ),
      observedGeneration: pulumi.decodeOptionalInput(
        map['observedGeneration'],
        pulumi.decodeInt,
      ),
    );
  }
}
