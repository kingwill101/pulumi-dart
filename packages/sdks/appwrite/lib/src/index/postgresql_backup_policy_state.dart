import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering PostgresqlBackupPolicy resources.
class const PostgresqlBackupPolicyState({
  /// The policy creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The dedicated database ID the policy backs up. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? databaseId,

  /// Whether the policy is enabled. Defaults to true.
  final pulumi.Input<bool?>? enabled,

  /// The backup policy name.
  final pulumi.Input<String?>? name,

  /// The backup policy ID. Must be unique within the database. Generated when omitted. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? postgresqlBackupPolicyId,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The single resource the policy backs up, when scoped to one.
  final pulumi.Input<String?>? resourceId,

  /// The type of the single resource the policy backs up.
  final pulumi.Input<String?>? resourceType,

  /// The resources covered by this policy.
  final pulumi.Input<List<String>?>? resources,

  /// How many days to keep each backup before it is deleted automatically.
  final pulumi.Input<int?>? retention,

  /// The backup schedule in CRON format, for example `0 3 * * *` for daily at 03:00 UTC.
  final pulumi.Input<String?>? schedule,

  /// The services covered by this policy.
  final pulumi.Input<List<String>?>? services,

  /// The backup type. `full` takes a complete snapshot; `incremental` stores changes since the last backup. Changing this replaces the policy. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? type,

  /// The policy last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'databaseId': ?databaseId,
      'enabled': ?enabled,
      'name': ?name,
      'postgresqlBackupPolicyId': ?postgresqlBackupPolicyId,
      'projectId': ?projectId,
      'resourceId': ?resourceId,
      'resourceType': ?resourceType,
      'resources': ?resources,
      'retention': ?retention,
      'schedule': ?schedule,
      'services': ?services,
      'type': ?type,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      databaseId: pulumi.decodeOptionalInput(
        map['databaseId'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      postgresqlBackupPolicyId: pulumi.decodeOptionalInput(
        map['postgresqlBackupPolicyId'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      retention: pulumi.decodeOptionalInput(map['retention'], pulumi.decodeInt),
      schedule: pulumi.decodeOptionalInput(
        map['schedule'],
        pulumi.decodeString,
      ),
      services: pulumi.decodeOptionalInput(
        map['services'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
