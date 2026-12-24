// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gang_scheduling_policy.dart';

/// PodGroupPolicy defines the scheduling configuration for a PodGroup.
class const PodGroupPolicy({
  /// Basic specifies that the pods in this group should be scheduled using standard Kubernetes scheduling behavior.
  final pulumi.Input<Map<String, dynamic>?>? basic,

  /// Gang specifies that the pods in this group should be scheduled using all-or-nothing semantics.
  final pulumi.Input<GangSchedulingPolicy?>? gang,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basic': ?basic,
      'gang':
          ?pulumi.Input.mapOptionalInputValue<
            GangSchedulingPolicy,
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
        GangSchedulingPolicy.fromMap,
      ),
    );
  }
}
