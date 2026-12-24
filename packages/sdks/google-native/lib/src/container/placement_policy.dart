// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'placement_policy_type.dart';

/// PlacementPolicy defines the placement policy used by the node pool.
class const PlacementPolicy({
  /// If set, refers to the name of a custom resource policy supplied by the user. The resource policy must be in the same project and region as the node pool. If not found, InvalidArgument error is returned.
  final pulumi.Input<String?>? policyName,

  /// Optional. TPU placement topology for pod slice node pool. https://cloud.google.com/tpu/docs/types-topologies#tpu_topologies
  final pulumi.Input<String?>? tpuTopology,

  /// The type of placement.
  final pulumi.Input<PlacementPolicyType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyName': ?policyName,
      'tpuTopology': ?tpuTopology,
      'type': ?pulumi.Input.mapOptionalInputValue<PlacementPolicyType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyName: pulumi.decodeOptionalInput(
        map['policyName'],
        pulumi.decodeString,
      ),
      tpuTopology: pulumi.decodeOptionalInput(
        map['tpuTopology'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        PlacementPolicyType.fromValue,
      ),
    );
  }
}
