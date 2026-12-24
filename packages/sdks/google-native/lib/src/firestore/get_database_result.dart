// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDatabase.
class const GetDatabaseResult({
  /// The App Engine integration mode to use for this database.
  final String? appEngineIntegrationMode,

  /// The concurrency control mode to use for this database.
  final String? concurrencyMode,

  /// The timestamp at which this database was created. Databases created before 2016 do not populate create_time.
  final String? createTime,

  /// State of delete protection for the database.
  final String? deleteProtectionState,

  /// The earliest timestamp at which older versions of the data can be read from the database. See [version_retention_period] above; this field is populated with `now - version_retention_period`. This value is continuously updated, and becomes stale the moment it is queried. If you are using this value to recover data, make sure to account for the time from the moment when the value is queried to the moment when you initiate the recovery.
  final String? earliestVersionTime,

  /// This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding.
  final String? etag,

  /// The key_prefix for this database. This key_prefix is used, in combination with the project id ("~") to construct the application id that is returned from the Cloud Datastore APIs in Google App Engine first generation runtimes. This value may be empty in which case the appid to use for URL-encoded keys is the project_id (eg: foo instead of v~foo).
  final String? keyPrefix,

  /// The location of the database. Available locations are listed at https://cloud.google.com/firestore/docs/locations.
  final String? location,

  /// The resource name of the Database. Format: `projects/{project}/databases/{database}`
  final String? name,

  /// Whether to enable the PITR feature on this database.
  final String? pointInTimeRecoveryEnablement,

  /// The type of the database. See https://cloud.google.com/datastore/docs/firestore-or-datastore for information about how to choose.
  final String? type,

  /// The system-generated UUID4 for this Database.
  final String? uid,

  /// The timestamp at which this database was most recently updated. Note this only includes updates to the database resource and not data contained by the database.
  final String? updateTime,

  /// The period during which past versions of data are retained in the database. Any read or query can specify a `read_time` within this window, and will read the state of the database at that time. If the PITR feature is enabled, the retention period is 7 days. Otherwise, the retention period is 1 hour.
  final String? versionRetentionPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appEngineIntegrationMode': ?appEngineIntegrationMode,
      'concurrencyMode': ?concurrencyMode,
      'createTime': ?createTime,
      'deleteProtectionState': ?deleteProtectionState,
      'earliestVersionTime': ?earliestVersionTime,
      'etag': ?etag,
      'keyPrefix': ?keyPrefix,
      'location': ?location,
      'name': ?name,
      'pointInTimeRecoveryEnablement': ?pointInTimeRecoveryEnablement,
      'type': ?type,
      'uid': ?uid,
      'updateTime': ?updateTime,
      'versionRetentionPeriod': ?versionRetentionPeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appEngineIntegrationMode: pulumi.decodeOptional(
        map['appEngineIntegrationMode'],
        pulumi.decodeString,
      ),
      concurrencyMode: pulumi.decodeOptional(
        map['concurrencyMode'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteProtectionState: pulumi.decodeOptional(
        map['deleteProtectionState'],
        pulumi.decodeString,
      ),
      earliestVersionTime: pulumi.decodeOptional(
        map['earliestVersionTime'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      keyPrefix: pulumi.decodeOptional(map['keyPrefix'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pointInTimeRecoveryEnablement: pulumi.decodeOptional(
        map['pointInTimeRecoveryEnablement'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      versionRetentionPeriod: pulumi.decodeOptional(
        map['versionRetentionPeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
