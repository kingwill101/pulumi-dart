// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_configuration_policy_group_args_doc}
/// Arguments for getConfigurationPolicyGroup.
/// {@endtemplate}
/// {@macro pulumi_network_get_configuration_policy_group_args_doc}
class const GetConfigurationPolicyGroupArgs({
  /// The name of the ConfigurationPolicyGroup being retrieved.
  required final pulumi.Input<String> configurationPolicyGroupName,

  /// The resource group name of the VpnServerConfiguration.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the VpnServerConfiguration.
  required final pulumi.Input<String> vpnServerConfigurationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationPolicyGroupName': configurationPolicyGroupName,
      'resourceGroupName': resourceGroupName,
      'vpnServerConfigurationName': vpnServerConfigurationName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationPolicyGroupName: pulumi.decodeInput(
        map['configurationPolicyGroupName'],
        pulumi.decodeString,
      ),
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
