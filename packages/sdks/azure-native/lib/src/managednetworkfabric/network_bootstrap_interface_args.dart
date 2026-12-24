// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_network_bootstrap_interface_args_doc}
/// The set of arguments for NetworkBootstrapInterface.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_network_bootstrap_interface_args_doc}
class const NetworkBootstrapInterfaceArgs({
  /// Additional description of the interface.
  final pulumi.Input<String?>? additionalDescription,

  /// Switch configuration description.
  final pulumi.Input<String?>? annotation,

  /// Name of the Network Bootstrap Device.
  required final pulumi.Input<String> networkBootstrapDeviceName,

  /// Name of the Network Bootstrap Interface.
  final pulumi.Input<String?>? networkBootstrapInterfaceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Serial number of the interface. Format of serial Number - Make;Model;HardwareRevisionId;SerialNumber.
  final pulumi.Input<String?>? serialNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalDescription': ?additionalDescription,
      'annotation': ?annotation,
      'networkBootstrapDeviceName': networkBootstrapDeviceName,
      'networkBootstrapInterfaceName': ?networkBootstrapInterfaceName,
      'resourceGroupName': resourceGroupName,
      'serialNumber': ?serialNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalDescription: pulumi.decodeOptionalInput(
        map['additionalDescription'],
        pulumi.decodeString,
      ),
      annotation: pulumi.decodeOptionalInput(
        map['annotation'],
        pulumi.decodeString,
      ),
      networkBootstrapDeviceName: pulumi.decodeInput(
        map['networkBootstrapDeviceName'],
        pulumi.decodeString,
      ),
      networkBootstrapInterfaceName: pulumi.decodeOptionalInput(
        map['networkBootstrapInterfaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeOptionalInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
    );
  }
}
