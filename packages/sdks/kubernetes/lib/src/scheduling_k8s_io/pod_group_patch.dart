// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pod_group_policy_patch.dart';

/// PodGroup represents a set of pods with a common scheduling policy.
class const PodGroupPatch({
  /// Name is a unique identifier for the PodGroup within the Workload. It must be a DNS label. This field is immutable.
  final pulumi.Input<String?>? name,

  /// Policy defines the scheduling policy for this PodGroup.
  final pulumi.Input<PodGroupPolicyPatch?>? policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            PodGroupPolicyPatch,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        PodGroupPolicyPatch.fromMap,
      ),
    );
  }
}
