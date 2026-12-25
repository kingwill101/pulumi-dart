import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_postgresql_backup_policy_postgresql_backup_policy_args_doc}
/// The set of arguments for PostgresqlBackupPolicy.
/// {@endtemplate}
/// {@macro pulumi_index_postgresql_backup_policy_postgresql_backup_policy_args_doc}
class const PostgresqlBackupPolicyArgs({
  /// The dedicated database ID the policy backs up. Changing this forces a new resource to be created.
  required final pulumi.Input<String> databaseId,

  /// Whether the policy is enabled. Defaults to true.
  final pulumi.Input<bool?>? enabled,

  /// The backup policy name.
  final pulumi.Input<String?>? name,

  /// The backup policy ID. Must be unique within the database. Generated when omitted. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? postgresqlBackupPolicyId,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// How many days to keep each backup before it is deleted automatically.
  required final pulumi.Input<int> retention,

  /// The backup schedule in CRON format, for example `0 3 * * *` for daily at 03:00 UTC.
  required final pulumi.Input<String> schedule,

  /// The backup type. `full` takes a complete snapshot; `incremental` stores changes since the last backup. Changing this replaces the policy. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseId': databaseId,
      'enabled': ?enabled,
      'name': ?name,
      'postgresqlBackupPolicyId': ?postgresqlBackupPolicyId,
      'projectId': ?projectId,
      'retention': retention,
      'schedule': schedule,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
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
      retention: pulumi.decodeInput(map['retention'], pulumi.decodeInt),
      schedule: pulumi.decodeInput(map['schedule'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
