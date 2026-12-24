// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hci_edge_device_properties.dart';

/// {@template pulumi_azurestackhci_hci_edge_device_args_doc}
/// The set of arguments for HciEdgeDevice.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_hci_edge_device_args_doc}
class const HciEdgeDeviceArgs({
  /// Name of Device
  final pulumi.Input<String?>? edgeDeviceName,

  /// Edge device kind.
  /// Expected value is 'HCI'.
  required final pulumi.Input<String> kind,

  /// properties for Arc-enabled edge device with HCI OS.
  final pulumi.Input<HciEdgeDeviceProperties?>? properties,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edgeDeviceName': ?edgeDeviceName,
      'kind': kind,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            HciEdgeDeviceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edgeDeviceName: pulumi.decodeOptionalInput(
        map['edgeDeviceName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        HciEdgeDeviceProperties.fromMap,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
