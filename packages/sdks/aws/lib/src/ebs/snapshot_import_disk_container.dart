// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'snapshot_import_disk_container_user_bucket.dart';

class const SnapshotImportDiskContainer({
  /// The description of the disk image being imported.
  final pulumi.Input<String?>? description,

  /// The format of the disk image being imported. One of `VHD` or `VMDK`.
  required final pulumi.Input<String> format,

  /// The URL to the Amazon S3-based disk image being imported. It can either be an HTTPS URL (`https://..`) or an Amazon S3 URL (`s3://..`). One of `url` or `userBucket` must be set.
  final pulumi.Input<String?>? url,

  /// The Amazon S3 bucket for the disk image. One of `url` or `userBucket` must be set. Detailed below.
  final pulumi.Input<SnapshotImportDiskContainerUserBucket?>? userBucket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'format': format,
      'url': ?url,
      'userBucket':
          ?pulumi.Input.mapOptionalInputValue<
            SnapshotImportDiskContainerUserBucket,
            Map<String, dynamic>
          >(userBucket, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      userBucket: pulumi.decodeOptionalObjectInput(
        map['userBucket'],
        SnapshotImportDiskContainerUserBucket.fromMap,
      ),
    );
  }
}
