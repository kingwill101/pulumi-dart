// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDropletSnapshot.
class const GetDropletSnapshotResult({
  /// The date and time the Droplet snapshot was created.
  final String? createdAt,

  /// The ID of the Droplet from which the Droplet snapshot originated.
  final String? dropletId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The minimum size in gigabytes required for a Droplet to be created based on this Droplet snapshot.
  final int? minDiskSize,
  final bool? mostRecent,
  final String? name,
  final String? nameRegex,
  final String? region,

  /// A list of DigitalOcean region "slugs" indicating where the Droplet snapshot is available.
  final List<String>? regions,

  /// The billable size of the Droplet snapshot in gigabytes.
  final double? size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'dropletId': ?dropletId,
      'id': ?id,
      'minDiskSize': ?minDiskSize,
      'mostRecent': ?mostRecent,
      'name': ?name,
      'nameRegex': ?nameRegex,
      'region': ?region,
      'regions': ?regions,
      'size': ?size,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      dropletId: pulumi.decodeOptional(map['dropletId'], pulumi.decodeString),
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
    );
  }
}
