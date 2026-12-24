// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'io_tdevice_info.dart';

/// {@template pulumi_databoxedge_io_taddon_args_doc}
/// The set of arguments for IoTAddon.
/// {@endtemplate}
/// {@macro pulumi_databoxedge_io_taddon_args_doc}
class const IoTAddonArgs({
  /// The addon name.
  final pulumi.Input<String?>? addonName,

  /// The device name.
  required final pulumi.Input<String> deviceName,

  /// IoT device metadata to which appliance needs to be connected.
  required final pulumi.Input<IoTDeviceInfo> ioTDeviceDetails,

  /// IoT edge device to which the IoT Addon needs to be configured.
  required final pulumi.Input<IoTDeviceInfo> ioTEdgeDeviceDetails,

  /// Addon type.
  /// Expected value is 'IotEdge'.
  required final pulumi.Input<String> kind,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The role name.
  required final pulumi.Input<String> roleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonName': ?addonName,
      'deviceName': deviceName,
      'ioTDeviceDetails':
          pulumi.Input.mapInputValue<IoTDeviceInfo, Map<String, dynamic>>(
            ioTDeviceDetails,
            (value) => value.toMap(),
          ),
      'ioTEdgeDeviceDetails':
          pulumi.Input.mapInputValue<IoTDeviceInfo, Map<String, dynamic>>(
            ioTEdgeDeviceDetails,
            (value) => value.toMap(),
          ),
      'kind': kind,
      'resourceGroupName': resourceGroupName,
      'roleName': roleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonName: pulumi.decodeOptionalInput(
        map['addonName'],
        pulumi.decodeString,
      ),
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      ioTDeviceDetails: pulumi.decodeObjectInput(
        map['ioTDeviceDetails'],
        IoTDeviceInfo.fromMap,
      ),
      ioTEdgeDeviceDetails: pulumi.decodeObjectInput(
        map['ioTEdgeDeviceDetails'],
        IoTDeviceInfo.fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      roleName: pulumi.decodeInput(map['roleName'], pulumi.decodeString),
    );
  }
}
