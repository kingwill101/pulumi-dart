// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_network_interface_args_doc}
/// The set of arguments for NetworkInterface.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_network_interface_args_doc}
class const NetworkInterfaceArgs({
  /// Switch configuration description.
  final pulumi.Input<String?>? annotation,

  /// Name of the Network Device.
  required final pulumi.Input<String> networkDeviceName,

  /// Name of the Network Interface.
  final pulumi.Input<String?>? networkInterfaceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotation': ?annotation,
      'networkDeviceName': networkDeviceName,
      'networkInterfaceName': ?networkInterfaceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotation: pulumi.decodeOptionalInput(
        map['annotation'],
        pulumi.decodeString,
      ),
      networkDeviceName: pulumi.decodeInput(
        map['networkDeviceName'],
        pulumi.decodeString,
      ),
      networkInterfaceName: pulumi.decodeOptionalInput(
        map['networkInterfaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
