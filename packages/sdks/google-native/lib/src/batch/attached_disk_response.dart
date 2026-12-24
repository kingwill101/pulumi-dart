// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_response.dart';

/// A new or an existing persistent disk (PD) or a local ssd attached to a VM instance.
class const AttachedDiskResponse({
  /// Device name that the guest operating system will see. It is used by Runnable.volumes field to mount disks. So please specify the device_name if you want Batch to help mount the disk, and it should match the device_name field in volumes.
  required final pulumi.Input<String> deviceName,

  /// Name of an existing PD.
  required final pulumi.Input<String> existingDisk,
  required final pulumi.Input<DiskResponse> newDisk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceName': deviceName,
      'existingDisk': existingDisk,
      'newDisk': pulumi.Input.mapInputValue<DiskResponse, Map<String, dynamic>>(
        newDisk,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      existingDisk: pulumi.decodeInput(
        map['existingDisk'],
        pulumi.decodeString,
      ),
      newDisk: pulumi.decodeObjectInput(map['newDisk'], DiskResponse.fromMap),
    );
  }
}
