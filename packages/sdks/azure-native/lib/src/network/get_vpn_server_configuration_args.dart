// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_vpn_server_configuration_args_doc}
/// Arguments for getVpnServerConfiguration.
/// {@endtemplate}
/// {@macro pulumi_network_get_vpn_server_configuration_args_doc}
class const GetVpnServerConfigurationArgs({
  /// The resource group name of the VpnServerConfiguration.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the VpnServerConfiguration being retrieved.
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
