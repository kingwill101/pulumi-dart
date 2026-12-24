// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_serialconsole_get_serial_port_args_doc}
/// Arguments for getSerialPort.
/// {@endtemplate}
/// {@macro pulumi_serialconsole_get_serial_port_args_doc}
class const GetSerialPortArgs({
  /// The resource name, or subordinate path, for the parent of the serial port. For example: the name of the virtual machine.
  required final pulumi.Input<String> parentResource,

  /// The resource type of the parent resource.  For example: 'virtualMachines' or 'virtualMachineScaleSets'
  required final pulumi.Input<String> parentResourceType,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The namespace of the resource provider.
  required final pulumi.Input<String> resourceProviderNamespace,

  /// The name of the serial port to connect to.
  required final pulumi.Input<String> serialPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parentResource': parentResource,
      'parentResourceType': parentResourceType,
      'resourceGroupName': resourceGroupName,
      'resourceProviderNamespace': resourceProviderNamespace,
      'serialPort': serialPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parentResource: pulumi.decodeInput(
        map['parentResource'],
        pulumi.decodeString,
      ),
      parentResourceType: pulumi.decodeInput(
        map['parentResourceType'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceProviderNamespace: pulumi.decodeInput(
        map['resourceProviderNamespace'],
        pulumi.decodeString,
      ),
      serialPort: pulumi.decodeInput(map['serialPort'], pulumi.decodeString),
    );
  }
}
