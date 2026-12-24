// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTracker.
class const GetTrackerResult({
  /// Timestamp for when the tracker resource was created in ISO 8601 format.
  final String? createTime,

  /// Optional description for the tracker resource.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Key identifier for an AWS KMS customer managed key assigned to the Amazon Location resource.
  final String? kmsKeyId,

  /// Position filtering method of the tracker resource.
  final String? positionFiltering,
  final String? region,

  /// Key-value map of resource tags for the tracker.
  final Map<String, String>? tags,

  /// ARN for the tracker resource. Used when you need to specify a resource across all AWS.
  final String? trackerArn,
  final String? trackerName,

  /// Timestamp for when the tracker resource was last updated in ISO 8601 format.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'id': ?id,
      'kmsKeyId': ?kmsKeyId,
      'positionFiltering': ?positionFiltering,
      'region': ?region,
      'tags': ?tags,
      'trackerArn': ?trackerArn,
      'trackerName': ?trackerName,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      positionFiltering: pulumi.decodeOptional(
        map['positionFiltering'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trackerArn: pulumi.decodeOptional(map['trackerArn'], pulumi.decodeString),
      trackerName: pulumi.decodeOptional(
        map['trackerName'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
