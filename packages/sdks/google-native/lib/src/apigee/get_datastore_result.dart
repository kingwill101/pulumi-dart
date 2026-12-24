// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_datastore_config_response.dart';

/// Result data returned by getDatastore.
class const GetDatastoreResult({
  /// Datastore create time, in milliseconds since the epoch of 1970-01-01T00:00:00Z
  final String? createTime,

  /// Datastore Configurations.
  final GoogleCloudApigeeV1DatastoreConfigResponse? datastoreConfig,

  /// Display name in UI
  final String? displayName,

  /// Datastore last update time, in milliseconds since the epoch of 1970-01-01T00:00:00Z
  final String? lastUpdateTime,

  /// Organization that the datastore belongs to
  final String? org,

  /// Resource link of Datastore. Example: `/organizations/{org}/analytics/datastores/{uuid}`
  final String? self,

  /// Destination storage type. Supported types `gcs` or `bigquery`.
  final String? targetType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'datastoreConfig': ?datastoreConfig?.toMap(),
      'displayName': ?displayName,
      'lastUpdateTime': ?lastUpdateTime,
      'org': ?org,
      'self': ?self,
      'targetType': ?targetType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      datastoreConfig: pulumi.decodeNullableObject(
        map['datastoreConfig'],
        GoogleCloudApigeeV1DatastoreConfigResponse.fromMap,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      lastUpdateTime: pulumi.decodeOptional(
        map['lastUpdateTime'],
        pulumi.decodeString,
      ),
      org: pulumi.decodeOptional(map['org'], pulumi.decodeString),
      self: pulumi.decodeOptional(map['self'], pulumi.decodeString),
      targetType: pulumi.decodeOptional(map['targetType'], pulumi.decodeString),
    );
  }
}
