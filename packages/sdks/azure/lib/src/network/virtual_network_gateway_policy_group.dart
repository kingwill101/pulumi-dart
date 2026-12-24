// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_gateway_policy_group_policy_member.dart';

class const VirtualNetworkGatewayPolicyGroup({
  /// Is this a Default Virtual Network Gateway Policy Group? Defaults to `false`.
  final pulumi.Input<bool?>? isDefault,

  /// The name of the Virtual Network Gateway Policy Group.
  required final pulumi.Input<String> name,

  /// One or more `policyMember` blocks as defined below.
  required final pulumi.Input<
    List<VirtualNetworkGatewayPolicyGroupPolicyMember>
  >
  policyMembers,

  /// The priority for the Virtual Network Gateway Policy Group. Defaults to `0`.
  final pulumi.Input<int?>? priority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isDefault': ?isDefault,
      'name': name,
      'policyMembers':
          pulumi.Input.mapInputValue<
            List<VirtualNetworkGatewayPolicyGroupPolicyMember>,
            List<Map<String, dynamic>>
          >(
            policyMembers,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkGatewayPolicyGroupPolicyMember,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'priority': ?priority,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      policyMembers: pulumi.decodeInput(
        map['policyMembers'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkGatewayPolicyGroupPolicyMember.fromMap,
        ),
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
    );
  }
}
