// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pod_group_policy.dart';

/// PodGroup represents a set of pods with a common scheduling policy.
class const PodGroup({
  /// Name is a unique identifier for the PodGroup within the Workload. It must be a DNS label. This field is immutable.
  required final pulumi.Input<String> name,

  /// Policy defines the scheduling policy for this PodGroup.
  required final pulumi.Input<PodGroupPolicy> policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'policy':
          pulumi.Input.mapInputValue<PodGroupPolicy, Map<String, dynamic>>(
            policy,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      policy: pulumi.decodeObjectInput(map['policy'], PodGroupPolicy.fromMap),
    );
  }
}
