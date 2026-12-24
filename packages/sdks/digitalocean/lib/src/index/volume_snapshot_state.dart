// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VolumeSnapshot resources.
class const VolumeSnapshotState({
  /// The date and time the volume snapshot was created.
  final pulumi.Input<String?>? createdAt,

  /// The minimum size in gigabytes required for a volume to be created based on this volume snapshot.
  final pulumi.Input<int?>? minDiskSize,

  /// A name for the volume snapshot.
  final pulumi.Input<String?>? name,

  /// A list of DigitalOcean region "slugs" indicating where the volume snapshot is available.
  final pulumi.Input<List<String>?>? regions,

  /// The billable size of the volume snapshot in gigabytes.
  final pulumi.Input<double?>? size,

  /// A list of the tags to be applied to this volume snapshot.
  final pulumi.Input<List<String>?>? tags,

  /// The ID of the volume from which the volume snapshot originated.
  final pulumi.Input<String?>? volumeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'minDiskSize': ?minDiskSize,
      'name': ?name,
      'regions': ?regions,
      'size': ?size,
      'tags': ?tags,
      'volumeId': ?volumeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      minDiskSize: pulumi.decodeOptionalInput(
        map['minDiskSize'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeNumber),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      volumeId: pulumi.decodeOptionalInput(
        map['volumeId'],
        pulumi.decodeString,
      ),
    );
  }
}
