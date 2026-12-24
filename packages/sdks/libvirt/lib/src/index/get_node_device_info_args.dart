// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_node_device_info_get_node_device_info_args_doc}
/// Arguments for getNodeDeviceInfo.
/// {@endtemplate}
/// {@macro pulumi_index_get_node_device_info_get_node_device_info_args_doc}
class const GetNodeDeviceInfoArgs({
  /// Device name from `libvirt.getNodeDevices` data source (e.g., `pci_0000_00_1f_2`).
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeInput(map['name'], pulumi.decodeString));
  }
}
