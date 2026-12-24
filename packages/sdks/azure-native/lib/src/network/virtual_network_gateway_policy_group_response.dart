// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';
import 'virtual_network_gateway_policy_group_member_response.dart';

/// Parameters for VirtualNetworkGatewayPolicyGroup.
class const VirtualNetworkGatewayPolicyGroupResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Shows if this is a Default VirtualNetworkGatewayPolicyGroup or not.
  required final pulumi.Input<bool> isDefault,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Multiple PolicyMembers for VirtualNetworkGatewayPolicyGroup.
  required final pulumi.Input<
    List<VirtualNetworkGatewayPolicyGroupMemberResponse>
  >
  policyMembers,

  /// Priority for VirtualNetworkGatewayPolicyGroup.
  required final pulumi.Input<int> priority,

  /// The provisioning state of the VirtualNetworkGatewayPolicyGroup resource.
  required final pulumi.Input<String> provisioningState,

  /// List of references to vngClientConnectionConfigurations.
  required final pulumi.Input<List<SubResourceResponse>>
  vngClientConnectionConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'id': ?id,
      'isDefault': isDefault,
      'name': ?name,
      'policyMembers':
          pulumi.Input.mapInputValue<
            List<VirtualNetworkGatewayPolicyGroupMemberResponse>,
            List<Map<String, dynamic>>
          >(
            policyMembers,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkGatewayPolicyGroupMemberResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'priority': priority,
      'provisioningState': provisioningState,
      'vngClientConnectionConfigurations':
          pulumi.Input.mapInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            vngClientConnectionConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      isDefault: pulumi.decodeInput(map['isDefault'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyMembers: pulumi.decodeInput(
        map['policyMembers'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkGatewayPolicyGroupMemberResponse.fromMap,
        ),
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      vngClientConnectionConfigurations: pulumi.decodeInput(
        map['vngClientConnectionConfigurations'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
    );
  }
}
