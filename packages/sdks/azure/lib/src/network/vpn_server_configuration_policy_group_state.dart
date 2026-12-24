// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_server_configuration_policy_group_policy.dart';

/// Input properties used for looking up and filtering VpnServerConfigurationPolicyGroup resources.
class const VpnServerConfigurationPolicyGroupState({
  /// Is this a default VPN Server Configuration Policy Group? Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? isDefault,

  /// The Name which should be used for this VPN Server Configuration Policy Group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// One or more `policy` blocks as documented below.
  final pulumi.Input<List<VpnServerConfigurationPolicyGroupPolicy>?>? policies,

  /// The priority of this VPN Server Configuration Policy Group. Defaults to `0`.
  final pulumi.Input<int?>? priority,

  /// The ID of the VPN Server Configuration that the VPN Server Configuration Policy Group belongs to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? vpnServerConfigurationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isDefault': ?isDefault,
      'name': ?name,
      'policies':
          ?pulumi.Input.mapOptionalInputValue<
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
      'vpnServerConfigurationId': ?vpnServerConfigurationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnServerConfigurationPolicyGroupPolicy.fromMap,
        ),
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      vpnServerConfigurationId: pulumi.decodeOptionalInput(
        map['vpnServerConfigurationId'],
        pulumi.decodeString,
      ),
    );
  }
}
