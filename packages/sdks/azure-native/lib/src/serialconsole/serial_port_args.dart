// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'serial_port_state.dart';

/// {@template pulumi_serialconsole_serial_port_args_doc}
/// The set of arguments for SerialPort.
/// {@endtemplate}
/// {@macro pulumi_serialconsole_serial_port_args_doc}
class const SerialPortArgs({
  /// The resource name, or subordinate path, for the parent of the serial port. For example: the name of the virtual machine.
  required final pulumi.Input<String> parentResource,

  /// The resource type of the parent resource.  For example: 'virtualMachines' or 'virtualMachineScaleSets'
  required final pulumi.Input<String> parentResourceType,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The namespace of the resource provider.
  required final pulumi.Input<String> resourceProviderNamespace,

  /// The name of the serial port to create.
  final pulumi.Input<String?>? serialPort,

  /// Specifies whether the port is enabled for a serial console connection.
  final pulumi.Input<SerialPortState?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parentResource': parentResource,
      'parentResourceType': parentResourceType,
      'resourceGroupName': resourceGroupName,
      'resourceProviderNamespace': resourceProviderNamespace,
      'serialPort': ?serialPort,
      'state': ?pulumi.Input.mapOptionalInputValue<SerialPortState, String>(
        state,
        (value) => value.wireValue,
      ),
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
      serialPort: pulumi.decodeOptionalInput(
        map['serialPort'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        SerialPortState.fromValue,
      ),
    );
  }
}
