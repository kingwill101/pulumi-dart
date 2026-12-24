// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_volume_volume_args_doc}
/// The set of arguments for Volume.
/// {@endtemplate}
/// {@macro pulumi_index_volume_volume_args_doc}
class const VolumeArgs({
  /// A free-form text field up to a limit of 1024 bytes to describe a block storage volume.
  final pulumi.Input<String?>? description,

  /// Filesystem type (`xfs` or `ext4`) for the block storage volume.
  final pulumi.Input<String?>? filesystemType,

  /// Initial filesystem label for the block storage volume.
  final pulumi.Input<String?>? initialFilesystemLabel,

  /// Initial filesystem type (`xfs` or `ext4`) for the block storage volume.
  final pulumi.Input<dynamic>? initialFilesystemType,

  /// A name for the block storage volume. Must be lowercase and be composed only of numbers, letters and "-", up to a limit of 64 characters. The name must begin with a letter.
  final pulumi.Input<String?>? name,

  /// The region that the block storage volume will be created in.
  required final pulumi.Input<dynamic> region,

  /// The size of the block storage volume in GiB. If updated, can only be expanded.
  required final pulumi.Input<int> size,

  /// The ID of an existing volume snapshot from which the new volume will be created. If supplied, the region and size will be limited on creation to that of the referenced snapshot
  final pulumi.Input<String?>? snapshotId,

  /// A list of the tags to be applied to this Volume.
  final pulumi.Input<List<String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'filesystemType': ?filesystemType,
      'initialFilesystemLabel': ?initialFilesystemLabel,
      'initialFilesystemType': ?initialFilesystemType,
      'name': ?name,
      'region': region,
      'size': size,
      'snapshotId': ?snapshotId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      filesystemType: pulumi.decodeOptionalInput(
        map['filesystemType'],
        pulumi.decodeString,
      ),
      initialFilesystemLabel: pulumi.decodeOptionalInput(
        map['initialFilesystemLabel'],
        pulumi.decodeString,
      ),
      initialFilesystemType: pulumi.decodeOptionalInput(
        map['initialFilesystemType'],
        (value) => value,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], (value) => value),
      size: pulumi.decodeInput(map['size'], pulumi.decodeInt),
      snapshotId: pulumi.decodeOptionalInput(
        map['snapshotId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
