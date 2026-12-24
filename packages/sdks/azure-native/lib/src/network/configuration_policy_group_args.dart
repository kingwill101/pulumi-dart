// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_server_configuration_policy_group_member.dart';

/// {@template pulumi_network_configuration_policy_group_args_doc}
/// The set of arguments for ConfigurationPolicyGroup.
/// {@endtemplate}
/// {@macro pulumi_network_configuration_policy_group_args_doc}
class const ConfigurationPolicyGroupArgs({
  /// The name of the ConfigurationPolicyGroup.
  final pulumi.Input<String?>? configurationPolicyGroupName,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Shows if this is a Default VpnServerConfigurationPolicyGroup or not.
  final pulumi.Input<bool?>? isDefault,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Multiple PolicyMembers for VpnServerConfigurationPolicyGroup.
  final pulumi.Input<List<VpnServerConfigurationPolicyGroupMember>?>?
  policyMembers,

  /// Priority for VpnServerConfigurationPolicyGroup.
  final pulumi.Input<int?>? priority,

  /// The resource group name of the ConfigurationPolicyGroup.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the VpnServerConfiguration.
  required final pulumi.Input<String> vpnServerConfigurationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationPolicyGroupName': ?configurationPolicyGroupName,
      'id': ?id,
      'isDefault': ?isDefault,
      'name': ?name,
      'policyMembers':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnServerConfigurationPolicyGroupMember>,
            List<Map<String, dynamic>>
          >(
            policyMembers,
            (value) =>
                pulumi.Input.encodeList<
                  VpnServerConfigurationPolicyGroupMember,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'priority': ?priority,
      'resourceGroupName': resourceGroupName,
      'vpnServerConfigurationName': vpnServerConfigurationName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationPolicyGroupName: pulumi.decodeOptionalInput(
        map['configurationPolicyGroupName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyMembers: pulumi.decodeOptionalInput(
        map['policyMembers'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnServerConfigurationPolicyGroupMember.fromMap,
        ),
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      vpnServerConfigurationName: pulumi.decodeInput(
        map['vpnServerConfigurationName'],
        pulumi.decodeString,
      ),
    );
  }
}
