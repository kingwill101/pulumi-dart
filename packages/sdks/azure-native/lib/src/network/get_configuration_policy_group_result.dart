// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';
import 'vpn_server_configuration_policy_group_member_response.dart';

/// Result data returned by getConfigurationPolicyGroup.
class const GetConfigurationPolicyGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// Shows if this is a Default VpnServerConfigurationPolicyGroup or not.
  final bool? isDefault,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final String? name,

  /// List of references to P2SConnectionConfigurations.
  final List<SubResourceResponse>? p2SConnectionConfigurations,

  /// Multiple PolicyMembers for VpnServerConfigurationPolicyGroup.
  final List<VpnServerConfigurationPolicyGroupMemberResponse>? policyMembers,

  /// Priority for VpnServerConfigurationPolicyGroup.
  final int? priority,

  /// The provisioning state of the VpnServerConfigurationPolicyGroup resource.
  final String? provisioningState,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'isDefault': ?isDefault,
      'name': ?name,
      'p2SConnectionConfigurations': ?switch (p2SConnectionConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'policyMembers': ?switch (policyMembers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VpnServerConfigurationPolicyGroupMemberResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'priority': ?priority,
      'provisioningState': ?provisioningState,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isDefault: pulumi.decodeOptional(map['isDefault'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      p2SConnectionConfigurations: pulumi.decodeOptional(
        map['p2SConnectionConfigurations'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      policyMembers: pulumi.decodeOptional(
        map['policyMembers'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnServerConfigurationPolicyGroupMemberResponse.fromMap,
        ),
      ),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
