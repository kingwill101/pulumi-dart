// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_cmek_config.dart';

/// Input properties used for looking up and filtering Database resources.
class const DatabaseState({
  /// The App Engine integration mode to use for this database.
  /// Possible values are: `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? appEngineIntegrationMode,

  /// The CMEK (Customer Managed Encryption Key) configuration for a Firestore
  /// database. If not present, the database is secured by the default Google
  /// encryption key.
  /// Structure is documented below.
  final pulumi.Input<DatabaseCmekConfig?>? cmekConfig,

  /// The concurrency control mode to use for this database.
  /// Possible values are: `OPTIMISTIC`, `PESSIMISTIC`, `OPTIMISTIC_WITH_ENTITY_GROUPS`.
  final pulumi.Input<String?>? concurrencyMode,

  /// Output only. The timestamp at which this database was created.
  final pulumi.Input<String?>? createTime,

  /// The database edition. When set to 'ENTERPRISE', then type must be set to
  /// 'FIRESTORE_NATIVE'.
  /// Possible values are: `STANDARD`, `ENTERPRISE`.
  final pulumi.Input<String?>? databaseEdition,

  /// State of delete protection for the database.
  /// When delete protection is enabled, this database cannot be deleted.
  /// The default value is `DELETE_PROTECTION_STATE_UNSPECIFIED`, which is currently equivalent to `DELETE_PROTECTION_DISABLED`.
  /// **Note:** Additionally, to delete this database using `terraform destroy`, `deletionPolicy` must be set to `DELETE`.
  /// Possible values are: `DELETE_PROTECTION_STATE_UNSPECIFIED`, `DELETE_PROTECTION_ENABLED`, `DELETE_PROTECTION_DISABLED`.
  final pulumi.Input<String?>? deleteProtectionState,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to ABANDON.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Output only. The earliest timestamp at which older versions of the data can be read from the database. See versionRetentionPeriod above; this field is populated with now - versionRetentionPeriod.
  /// This value is continuously updated, and becomes stale the moment it is queried. If you are using this value to recover data, make sure to account for the time from the moment when the value is queried to the moment when you initiate the recovery.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? earliestVersionTime,

  /// Output only. This checksum is computed by the server based on the value of other fields,
  /// and may be sent on update and delete requests to ensure the client has an
  /// up-to-date value before proceeding.
  final pulumi.Input<String?>? etag,

  /// The Firestore API data access mode to use for this database. Can only be
  /// specified for 'ENTERPRISE' edition databases.
  /// Possible values are: `DATA_ACCESS_MODE_ENABLED`, `DATA_ACCESS_MODE_DISABLED`.
  final pulumi.Input<String?>? firestoreDataAccessMode,

  /// Output only. The keyPrefix for this database.
  /// This keyPrefix is used, in combination with the project id ("~") to construct the application id
  /// that is returned from the Cloud Datastore APIs in Google App Engine first generation runtimes.
  /// This value may be empty in which case the appid to use for URL-encoded keys is the projectId (eg: foo instead of v~foo).
  final pulumi.Input<String?>? keyPrefix,

  /// The location of the database. Available locations are listed at
  /// https://cloud.google.com/firestore/docs/locations.
  final pulumi.Input<String?>? locationId,

  /// The MongoDB compatible API data access mode to use for this database. Can
  /// only be specified for 'ENTERPRISE' edition databases.
  /// Possible values are: `DATA_ACCESS_MODE_ENABLED`, `DATA_ACCESS_MODE_DISABLED`.
  final pulumi.Input<String?>? mongodbCompatibleDataAccessMode,

  /// The ID to use for the database, which will become the final
  /// component of the database's resource name. This value should be 4-63
  /// characters. Valid characters are /[a-z][0-9]-/ with first character
  /// a letter and the last a letter or a number. Must not be
  /// UUID-like /[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}/.
  /// "(default)" database id is also valid.
  final pulumi.Input<String?>? name,

  /// Whether to enable the PITR feature on this database.
  /// If `POINT_IN_TIME_RECOVERY_ENABLED` is selected, reads are supported on selected versions of the data from within the past 7 days.
  /// versionRetentionPeriod and earliestVersionTime can be used to determine the supported versions. These include reads against any timestamp within the past hour
  /// and reads against 1-minute snapshots beyond 1 hour and within 7 days.
  /// If `POINT_IN_TIME_RECOVERY_DISABLED` is selected, reads are supported on any version of the data from within the past 1 hour.
  /// Default value is `POINT_IN_TIME_RECOVERY_DISABLED`.
  /// Possible values are: `POINT_IN_TIME_RECOVERY_ENABLED`, `POINT_IN_TIME_RECOVERY_DISABLED`.
  final pulumi.Input<String?>? pointInTimeRecoveryEnablement,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The Realtime Updates mode to use for this database. Can only be specified
  /// for 'ENTERPRISE' edition databases.
  /// Possible values are: `REALTIME_UPDATES_MODE_ENABLED`, `REALTIME_UPDATES_MODE_DISABLED`.
  final pulumi.Input<String?>? realtimeUpdatesMode,

  /// Input only. A map of resource manager tags. Resource manager tag keys
  /// and values have the same definition as resource manager tags.
  /// Keys must be in the format tagKeys/{tag_key_id}, and values are in the format tagValues/456.
  /// The field is ignored when empty. The field is immutable and causes
  /// resource replacement when mutated. To apply tags to an existing resource, see
  /// the `gcp.tags.TagValue` resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The type of the database.
  /// See https://cloud.google.com/datastore/docs/firestore-or-datastore
  /// for information about how to choose.
  /// Possible values are: `FIRESTORE_NATIVE`, `DATASTORE_MODE`.
  final pulumi.Input<String?>? type,

  /// Output only. The system-generated UUID4 for this Database.
  final pulumi.Input<String?>? uid,

  /// Output only. The timestamp at which this database was most recently updated.
  final pulumi.Input<String?>? updateTime,

  /// Output only. The period during which past versions of data are retained in the database.
  /// Any read or query can specify a readTime within this window, and will read the state of the database at that time.
  /// If the PITR feature is enabled, the retention period is 7 days. Otherwise, the retention period is 1 hour.
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s".
  final pulumi.Input<String?>? versionRetentionPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appEngineIntegrationMode': ?appEngineIntegrationMode,
      'cmekConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseCmekConfig,
            Map<String, dynamic>
          >(cmekConfig, (value) => value.toMap()),
      'concurrencyMode': ?concurrencyMode,
      'createTime': ?createTime,
      'databaseEdition': ?databaseEdition,
      'deleteProtectionState': ?deleteProtectionState,
      'deletionPolicy': ?deletionPolicy,
      'earliestVersionTime': ?earliestVersionTime,
      'etag': ?etag,
      'firestoreDataAccessMode': ?firestoreDataAccessMode,
      'keyPrefix': ?keyPrefix,
      'locationId': ?locationId,
      'mongodbCompatibleDataAccessMode': ?mongodbCompatibleDataAccessMode,
      'name': ?name,
      'pointInTimeRecoveryEnablement': ?pointInTimeRecoveryEnablement,
      'project': ?project,
      'realtimeUpdatesMode': ?realtimeUpdatesMode,
      'tags': ?tags,
      'type': ?type,
      'uid': ?uid,
      'updateTime': ?updateTime,
      'versionRetentionPeriod': ?versionRetentionPeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appEngineIntegrationMode: pulumi.decodeOptionalInput(
        map['appEngineIntegrationMode'],
        pulumi.decodeString,
      ),
      cmekConfig: pulumi.decodeOptionalObjectInput(
        map['cmekConfig'],
        DatabaseCmekConfig.fromMap,
      ),
      concurrencyMode: pulumi.decodeOptionalInput(
        map['concurrencyMode'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      databaseEdition: pulumi.decodeOptionalInput(
        map['databaseEdition'],
        pulumi.decodeString,
      ),
      deleteProtectionState: pulumi.decodeOptionalInput(
        map['deleteProtectionState'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      earliestVersionTime: pulumi.decodeOptionalInput(
        map['earliestVersionTime'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      firestoreDataAccessMode: pulumi.decodeOptionalInput(
        map['firestoreDataAccessMode'],
        pulumi.decodeString,
      ),
      keyPrefix: pulumi.decodeOptionalInput(
        map['keyPrefix'],
        pulumi.decodeString,
      ),
      locationId: pulumi.decodeOptionalInput(
        map['locationId'],
        pulumi.decodeString,
      ),
      mongodbCompatibleDataAccessMode: pulumi.decodeOptionalInput(
        map['mongodbCompatibleDataAccessMode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pointInTimeRecoveryEnablement: pulumi.decodeOptionalInput(
        map['pointInTimeRecoveryEnablement'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      realtimeUpdatesMode: pulumi.decodeOptionalInput(
        map['realtimeUpdatesMode'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      versionRetentionPeriod: pulumi.decodeOptionalInput(
        map['versionRetentionPeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
