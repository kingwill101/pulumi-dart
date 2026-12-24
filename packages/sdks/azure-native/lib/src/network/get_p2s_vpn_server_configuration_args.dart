// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_p2s_vpn_server_configuration_args_doc}
/// Arguments for getP2sVpnServerConfiguration.
/// {@endtemplate}
/// {@macro pulumi_network_get_p2s_vpn_server_configuration_args_doc}
class const GetP2sVpnServerConfigurationArgs({
  /// The name of the P2SVpnServerConfiguration.
  required final pulumi.Input<String> p2SVpnServerConfigurationName,

  /// The resource group name of the P2SVpnServerConfiguration.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the VirtualWan.
  required final pulumi.Input<String> virtualWanName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'p2SVpnServerConfigurationName': p2SVpnServerConfigurationName,
      'resourceGroupName': resourceGroupName,
      'virtualWanName': virtualWanName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      p2SVpnServerConfigurationName: pulumi.decodeInput(
        map['p2SVpnServerConfigurationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualWanName: pulumi.decodeInput(
        map['virtualWanName'],
        pulumi.decodeString,
      ),
    );
  }
}
