// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_disk_response.dart';

/// Defines the resource properties.
class const StorageProfileResponse({
  /// Gets or sets the list of virtual disks associated with the virtual machine.
  final pulumi.Input<List<VirtualDiskResponse>?>? disks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disks':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualDiskResponse>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualDiskResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disks: pulumi.decodeOptionalInput(
        map['disks'],
        (value) => pulumi.decodeObjectList(value, VirtualDiskResponse.fromMap),
      ),
    );
  }
}
