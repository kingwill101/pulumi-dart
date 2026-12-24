// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_network_interface_tap_configuration_args_doc}
/// Arguments for getNetworkInterfaceTapConfiguration.
/// {@endtemplate}
/// {@macro pulumi_network_get_network_interface_tap_configuration_args_doc}
class const GetNetworkInterfaceTapConfigurationArgs({
  /// The name of the network interface.
  required final pulumi.Input<String> networkInterfaceName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the tap configuration.
  required final pulumi.Input<String> tapConfigurationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkInterfaceName': networkInterfaceName,
      'resourceGroupName': resourceGroupName,
      'tapConfigurationName': tapConfigurationName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkInterfaceName: pulumi.decodeInput(
        map['networkInterfaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tapConfigurationName: pulumi.decodeInput(
        map['tapConfigurationName'],
        pulumi.decodeString,
      ),
    );
  }
}
