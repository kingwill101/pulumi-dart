// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';
import 'vpn_server_configuration_policy_group_member_response.dart';

/// VpnServerConfigurationPolicyGroup Resource.
class const VpnServerConfigurationPolicyGroupResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Shows if this is a Default VpnServerConfigurationPolicyGroup or not.
  final pulumi.Input<bool?>? isDefault,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// List of references to P2SConnectionConfigurations.
  required final pulumi.Input<List<SubResourceResponse>>
  p2SConnectionConfigurations,

  /// Multiple PolicyMembers for VpnServerConfigurationPolicyGroup.
  final pulumi.Input<List<VpnServerConfigurationPolicyGroupMemberResponse>?>?
  policyMembers,

  /// Priority for VpnServerConfigurationPolicyGroup.
  final pulumi.Input<int?>? priority,

  /// The provisioning state of the VpnServerConfigurationPolicyGroup resource.
  required final pulumi.Input<String> provisioningState,

  /// Resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'id': ?id,
      'isDefault': ?isDefault,
      'name': ?name,
      'p2SConnectionConfigurations':
          pulumi.Input.mapInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            p2SConnectionConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policyMembers':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnServerConfigurationPolicyGroupMemberResponse>,
            List<Map<String, dynamic>>
          >(
            policyMembers,
            (value) =>
                pulumi.Input.encodeList<
                  VpnServerConfigurationPolicyGroupMemberResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'priority': ?priority,
      'provisioningState': provisioningState,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      p2SConnectionConfigurations: pulumi.decodeInput(
        map['p2SConnectionConfigurations'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      policyMembers: pulumi.decodeOptionalInput(
        map['policyMembers'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnServerConfigurationPolicyGroupMemberResponse.fromMap,
        ),
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
