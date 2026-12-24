// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gang_scheduling_policy_patch_scheduling_k8s_io_v1alpha2.dart';

/// PodGroupSchedulingPolicy defines the scheduling configuration for a PodGroup. Exactly one policy must be set.
class const PodGroupSchedulingPolicyPatch({
  /// Basic specifies that the pods in this group should be scheduled using standard Kubernetes scheduling behavior.
  final pulumi.Input<Map<String, dynamic>?>? basic,

  /// Gang specifies that the pods in this group should be scheduled using all-or-nothing semantics.
  final pulumi.Input<GangSchedulingPolicyPatchSchedulingK8sIoV1alpha2?>? gang,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basic': ?basic,
      'gang':
          ?pulumi.Input.mapOptionalInputValue<
            GangSchedulingPolicyPatchSchedulingK8sIoV1alpha2,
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
        GangSchedulingPolicyPatchSchedulingK8sIoV1alpha2.fromMap,
      ),
    );
  }
}
