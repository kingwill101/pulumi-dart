// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'placement_policy_type_container_v1beta1.dart';

/// PlacementPolicy defines the placement policy used by the node pool.
class const PlacementPolicyContainerV1beta1({
  /// If set, refers to the name of a custom resource policy supplied by the user. The resource policy must be in the same project and region as the node pool. If not found, InvalidArgument error is returned.
  final pulumi.Input<String?>? policyName,

  /// TPU placement topology for pod slice node pool. https://cloud.google.com/tpu/docs/types-topologies#tpu_topologies
  final pulumi.Input<String?>? tpuTopology,

  /// The type of placement.
  final pulumi.Input<PlacementPolicyTypeContainerV1beta1?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyName': ?policyName,
      'tpuTopology': ?tpuTopology,
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            PlacementPolicyTypeContainerV1beta1,
            String
          >(type, (value) => value.wireValue),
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
        PlacementPolicyTypeContainerV1beta1.fromValue,
      ),
    );
  }
}
