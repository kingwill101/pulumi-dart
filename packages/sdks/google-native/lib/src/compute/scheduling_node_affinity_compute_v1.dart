// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduling_node_affinity_operator_compute_v1.dart';

/// Node Affinity: the configuration of desired nodes onto which this Instance could be scheduled.
class const SchedulingNodeAffinityComputeV1({
  /// Corresponds to the label key of Node resource.
  final pulumi.Input<String?>? key,

  /// Defines the operation of node selection. Valid operators are IN for affinity and NOT_IN for anti-affinity.
  final pulumi.Input<SchedulingNodeAffinityOperatorComputeV1?>? operator,

  /// Corresponds to the label values of Node resource.
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': ?key,
      'operator':
          ?pulumi.Input.mapOptionalInputValue<
            SchedulingNodeAffinityOperatorComputeV1,
            String
          >(operator, (value) => value.wireValue),
      'values': ?values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      operator: pulumi.decodeEnumOptionalInput(
        map['operator'],
        SchedulingNodeAffinityOperatorComputeV1.fromValue,
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
