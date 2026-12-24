// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurestackhci_get_hci_edge_device_args_doc}
/// Arguments for getHciEdgeDevice.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_get_hci_edge_device_args_doc}
class const GetHciEdgeDeviceArgs({
  /// Name of Device
  required final pulumi.Input<String> edgeDeviceName,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edgeDeviceName': edgeDeviceName,
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edgeDeviceName: pulumi.decodeInput(
        map['edgeDeviceName'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
