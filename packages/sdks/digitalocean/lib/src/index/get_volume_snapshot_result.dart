// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getVolumeSnapshot.
class const GetVolumeSnapshotResult({
  /// The date and time the volume snapshot was created.
  final String? createdAt,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The minimum size in gigabytes required for a volume to be created based on this volume snapshot.
  final int? minDiskSize,
  final bool? mostRecent,
  final String? name,
  final String? nameRegex,
  final String? region,

  /// A list of DigitalOcean region "slugs" indicating where the volume snapshot is available.
  final List<String>? regions,

  /// The billable size of the volume snapshot in gigabytes.
  final double? size,

  /// A list of the tags associated to the volume snapshot.
  final List<String>? tags,

  /// The ID of the volume from which the volume snapshot originated.
  final String? volumeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'id': ?id,
      'minDiskSize': ?minDiskSize,
      'mostRecent': ?mostRecent,
      'name': ?name,
      'nameRegex': ?nameRegex,
      'region': ?region,
      'regions': ?regions,
      'size': ?size,
      'tags': ?tags,
      'volumeId': ?volumeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      minDiskSize: pulumi.decodeOptional(map['minDiskSize'], pulumi.decodeInt),
      mostRecent: pulumi.decodeOptional(map['mostRecent'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nameRegex: pulumi.decodeOptional(map['nameRegex'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      regions: pulumi.decodeOptional(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeNumber),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      volumeId: pulumi.decodeOptional(map['volumeId'], pulumi.decodeString),
    );
  }
}
