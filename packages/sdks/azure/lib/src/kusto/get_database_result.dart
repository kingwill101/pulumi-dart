// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDatabase.
class const GetDatabaseResult({
  final String? clusterName,

  /// The time the data that should be kept in cache for fast queries as ISO 8601 timespan.
  final String? hotCachePeriod,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region in which the managed Kusto Database exists.
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// The size of the database in bytes.
  final double? size,

  /// The time the data should be kept before it stops being accessible to queries as ISO 8601 timespan.
  final String? softDeletePeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': ?clusterName,
      'hotCachePeriod': ?hotCachePeriod,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'size': ?size,
      'softDeletePeriod': ?softDeletePeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeOptional(
        map['clusterName'],
        pulumi.decodeString,
      ),
      hotCachePeriod: pulumi.decodeOptional(
        map['hotCachePeriod'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeNumber),
      softDeletePeriod: pulumi.decodeOptional(
        map['softDeletePeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
