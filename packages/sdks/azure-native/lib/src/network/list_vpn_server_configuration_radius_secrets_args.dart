// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_list_vpn_server_configuration_radius_secrets_args_doc}
/// Arguments for listVpnServerConfigurationRadiusSecrets.
/// {@endtemplate}
/// {@macro pulumi_network_list_vpn_server_configuration_radius_secrets_args_doc}
class const ListVpnServerConfigurationRadiusSecretsArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the VpnServerConfiguration.
  required final pulumi.Input<String> vpnServerConfigurationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'vpnServerConfigurationName': vpnServerConfigurationName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
