// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_server_configuration_policy_group_policy.dart';

/// {@template pulumi_network_vpn_server_configuration_policy_group_vpn_server_configuration_policy_group_args_doc}
/// The set of arguments for VpnServerConfigurationPolicyGroup.
/// {@endtemplate}
/// {@macro pulumi_network_vpn_server_configuration_policy_group_vpn_server_configuration_policy_group_args_doc}
class const VpnServerConfigurationPolicyGroupArgs({
  /// Is this a default VPN Server Configuration Policy Group? Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? isDefault,

  /// The Name which should be used for this VPN Server Configuration Policy Group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// One or more `policy` blocks as documented below.
  required final pulumi.Input<List<VpnServerConfigurationPolicyGroupPolicy>>
  policies,

  /// The priority of this VPN Server Configuration Policy Group. Defaults to `0`.
  final pulumi.Input<int?>? priority,

  /// The ID of the VPN Server Configuration that the VPN Server Configuration Policy Group belongs to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> vpnServerConfigurationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isDefault': ?isDefault,
      'name': ?name,
      'policies':
          pulumi.Input.mapInputValue<
            List<VpnServerConfigurationPolicyGroupPolicy>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<
                  VpnServerConfigurationPolicyGroupPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'priority': ?priority,
      'vpnServerConfigurationId': vpnServerConfigurationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policies: pulumi.decodeInput(
        map['policies'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnServerConfigurationPolicyGroupPolicy.fromMap,
        ),
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      vpnServerConfigurationId: pulumi.decodeInput(
        map['vpnServerConfigurationId'],
        pulumi.decodeString,
      ),
    );
  }
}
