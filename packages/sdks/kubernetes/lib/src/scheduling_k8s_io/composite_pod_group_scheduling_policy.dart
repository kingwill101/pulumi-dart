// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'composite_gang_scheduling_policy.dart';

/// CompositePodGroupSchedulingPolicy defines the scheduling configuration for a CompositePodGroup. Exactly one policy must be set.
class const CompositePodGroupSchedulingPolicy({
  /// basic specifies that the groups of this composite group should be scheduled independently. This field is immutable.
  final pulumi.Input<Map<String, dynamic>?>? basic,

  /// gang specifies that the groups of this composite group should be scheduled using all-or-nothing semantics.
  final pulumi.Input<CompositeGangSchedulingPolicy?>? gang,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basic': ?basic,
      'gang':
          ?pulumi.Input.mapOptionalInputValue<
            CompositeGangSchedulingPolicy,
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
        CompositeGangSchedulingPolicy.fromMap,
      ),
    );
  }
}
