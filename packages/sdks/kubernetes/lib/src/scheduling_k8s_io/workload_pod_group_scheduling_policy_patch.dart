// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workload_pod_group_gang_scheduling_policy_patch.dart';

/// WorkloadPodGroupSchedulingPolicy defines the scheduling policy for a group of pods managed by a workload controller. Exactly one policy must be set.
class const WorkloadPodGroupSchedulingPolicyPatch({
  /// basic specifies that standard, pod-by-pod Kubernetes scheduling behavior should be used.
  final pulumi.Input<Map<String, dynamic>?>? basic,

  /// gang specifies all-or-nothing scheduling semantics.
  final pulumi.Input<WorkloadPodGroupGangSchedulingPolicyPatch?>? gang,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basic': ?basic,
      'gang':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadPodGroupGangSchedulingPolicyPatch,
            Map<String, dynamic>
          >(gang, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basic: pulumi.decodeOptionalInput(
        map['basic'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      gang: pulumi.decodeOptionalObjectInput(
        map['gang'],
        WorkloadPodGroupGangSchedulingPolicyPatch.fromMap,
      ),
    );
  }
}
