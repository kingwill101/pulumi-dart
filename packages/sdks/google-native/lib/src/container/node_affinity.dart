// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_affinity_operator.dart';

/// Specifies the NodeAffinity key, values, and affinity operator according to [shared sole tenant node group affinities](https://cloud.google.com/compute/docs/nodes/sole-tenant-nodes#node_affinity_and_anti-affinity).
class const NodeAffinity({
  /// Key for NodeAffinity.
  final pulumi.Input<String?>? key,

  /// Operator for NodeAffinity.
  final pulumi.Input<NodeAffinityOperator?>? operator,

  /// Values for NodeAffinity.
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': ?key,
      'operator':
          ?pulumi.Input.mapOptionalInputValue<NodeAffinityOperator, String>(
            operator,
            (value) => value.wireValue,
          ),
      'values': ?values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      operator: pulumi.decodeEnumOptionalInput(
        map['operator'],
        NodeAffinityOperator.fromValue,
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
