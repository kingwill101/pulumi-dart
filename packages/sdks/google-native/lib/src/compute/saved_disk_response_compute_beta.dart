// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An instance-attached disk resource.
class const SavedDiskResponseComputeBeta({
  /// The architecture of the attached disk.
  required final pulumi.Input<String> architecture,

  /// Type of the resource. Always compute#savedDisk for attached disks.
  required final pulumi.Input<String> kind,

  /// Specifies a URL of the disk attached to the source instance.
  required final pulumi.Input<String> sourceDisk,

  /// Size of the individual disk snapshot used by this machine image.
  required final pulumi.Input<String> storageBytes,

  /// An indicator whether storageBytes is in a stable state or it is being adjusted as a result of shared storage reallocation. This status can either be UPDATING, meaning the size of the snapshot is being updated, or UP_TO_DATE, meaning the size of the snapshot is up-to-date.
  required final pulumi.Input<String> storageBytesStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture': architecture,
      'kind': kind,
      'sourceDisk': sourceDisk,
      'storageBytes': storageBytes,
      'storageBytesStatus': storageBytesStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeInput(
        map['architecture'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      sourceDisk: pulumi.decodeInput(map['sourceDisk'], pulumi.decodeString),
      storageBytes: pulumi.decodeInput(
        map['storageBytes'],
        pulumi.decodeString,
      ),
      storageBytesStatus: pulumi.decodeInput(
        map['storageBytesStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
