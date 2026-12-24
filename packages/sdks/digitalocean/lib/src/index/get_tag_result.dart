// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTag.
class const GetTagResult({
  /// A count of the database clusters that the tag is applied to.
  final int? databasesCount,

  /// A count of the Droplets the tag is applied to.
  final int? dropletsCount,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A count of the images that the tag is applied to.
  final int? imagesCount,
  final String? name,

  /// A count of the total number of resources that the tag is applied to.
  final int? totalResourceCount,

  /// A count of the volume snapshots that the tag is applied to.
  final int? volumeSnapshotsCount,

  /// A count of the volumes that the tag is applied to.
  final int? volumesCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databasesCount': ?databasesCount,
      'dropletsCount': ?dropletsCount,
      'id': ?id,
      'imagesCount': ?imagesCount,
      'name': ?name,
      'totalResourceCount': ?totalResourceCount,
      'volumeSnapshotsCount': ?volumeSnapshotsCount,
      'volumesCount': ?volumesCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databasesCount: pulumi.decodeOptional(
        map['databasesCount'],
        pulumi.decodeInt,
      ),
      dropletsCount: pulumi.decodeOptional(
        map['dropletsCount'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imagesCount: pulumi.decodeOptional(map['imagesCount'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      totalResourceCount: pulumi.decodeOptional(
        map['totalResourceCount'],
        pulumi.decodeInt,
      ),
      volumeSnapshotsCount: pulumi.decodeOptional(
        map['volumeSnapshotsCount'],
        pulumi.decodeInt,
      ),
      volumesCount: pulumi.decodeOptional(
        map['volumesCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
