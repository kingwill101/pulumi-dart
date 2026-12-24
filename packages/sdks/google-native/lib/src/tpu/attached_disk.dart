// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attached_disk_mode.dart';

/// A node-attached disk resource. Next ID: 8;
class const AttachedDisk({
  /// The mode in which to attach this disk. If not specified, the default is READ_WRITE mode. Only applicable to data_disks.
  final pulumi.Input<AttachedDiskMode?>? mode,

  /// Specifies the full path to an existing disk. For example: "projects/my-project/zones/us-central1-c/disks/my-disk".
  final pulumi.Input<String?>? sourceDisk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?pulumi.Input.mapOptionalInputValue<AttachedDiskMode, String>(
        mode,
        (value) => value.wireValue,
      ),
      'sourceDisk': ?sourceDisk,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeEnumOptionalInput(
        map['mode'],
        AttachedDiskMode.fromValue,
      ),
      sourceDisk: pulumi.decodeOptionalInput(
        map['sourceDisk'],
        pulumi.decodeString,
      ),
    );
  }
}
