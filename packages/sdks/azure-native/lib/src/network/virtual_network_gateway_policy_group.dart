// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_gateway_policy_group_member.dart';

/// Parameters for VirtualNetworkGatewayPolicyGroup.
class const VirtualNetworkGatewayPolicyGroup({
  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Shows if this is a Default VirtualNetworkGatewayPolicyGroup or not.
  required final pulumi.Input<bool> isDefault,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Multiple PolicyMembers for VirtualNetworkGatewayPolicyGroup.
  required final pulumi.Input<List<VirtualNetworkGatewayPolicyGroupMember>>
  policyMembers,

  /// Priority for VirtualNetworkGatewayPolicyGroup.
  required final pulumi.Input<int> priority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'isDefault': isDefault,
      'name': ?name,
      'policyMembers':
          pulumi.Input.mapInputValue<
            List<VirtualNetworkGatewayPolicyGroupMember>,
            List<Map<String, dynamic>>
          >(
            policyMembers,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkGatewayPolicyGroupMember,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'priority': priority,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      isDefault: pulumi.decodeInput(map['isDefault'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyMembers: pulumi.decodeInput(
        map['policyMembers'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkGatewayPolicyGroupMember.fromMap,
        ),
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
    );
  }
}
