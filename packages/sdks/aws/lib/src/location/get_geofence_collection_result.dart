// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getGeofenceCollection.
class const GetGeofenceCollectionResult({
  /// ARN for the geofence collection resource. Used when you need to specify a resource across all AWS.
  final String? collectionArn,
  final String? collectionName,

  /// Timestamp for when the geofence collection resource was created in ISO 8601 format.
  final String? createTime,

  /// Optional description of the geofence collection resource.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Key identifier for an AWS KMS customer managed key assigned to the Amazon Location resource.
  final String? kmsKeyId,
  final String? region,

  /// Key-value map of resource tags for the geofence collection.
  final Map<String, String>? tags,

  /// Timestamp for when the geofence collection resource was last updated in ISO 8601 format.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionArn': ?collectionArn,
      'collectionName': ?collectionName,
      'createTime': ?createTime,
      'description': ?description,
      'id': ?id,
      'kmsKeyId': ?kmsKeyId,
      'region': ?region,
      'tags': ?tags,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionArn: pulumi.decodeOptional(
        map['collectionArn'],
        pulumi.decodeString,
      ),
      collectionName: pulumi.decodeOptional(
        map['collectionName'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
