// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_tap.dart';

/// {@template pulumi_network_network_interface_tap_configuration_args_doc}
/// The set of arguments for NetworkInterfaceTapConfiguration.
/// {@endtemplate}
/// {@macro pulumi_network_network_interface_tap_configuration_args_doc}
class const NetworkInterfaceTapConfigurationArgs({
  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The name of the network interface.
  required final pulumi.Input<String> networkInterfaceName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the tap configuration.
  final pulumi.Input<String?>? tapConfigurationName,

  /// The reference to the Virtual Network Tap resource.
  final pulumi.Input<VirtualNetworkTap?>? virtualNetworkTap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'networkInterfaceName': networkInterfaceName,
      'resourceGroupName': resourceGroupName,
      'tapConfigurationName': ?tapConfigurationName,
      'virtualNetworkTap':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkTap,
            Map<String, dynamic>
          >(virtualNetworkTap, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkInterfaceName: pulumi.decodeInput(
        map['networkInterfaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tapConfigurationName: pulumi.decodeOptionalInput(
        map['tapConfigurationName'],
        pulumi.decodeString,
      ),
      virtualNetworkTap: pulumi.decodeOptionalObjectInput(
        map['virtualNetworkTap'],
        VirtualNetworkTap.fromMap,
      ),
    );
  }
}
