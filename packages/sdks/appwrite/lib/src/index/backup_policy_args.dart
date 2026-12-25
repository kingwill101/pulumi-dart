import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_backup_policy_backup_policy_args_doc}
/// The set of arguments for BackupPolicy.
/// {@endtemplate}
/// {@macro pulumi_index_backup_policy_backup_policy_args_doc}
class const BackupPolicyArgs({
  /// The backup policy ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? backupPolicyId,

  /// Whether the policy is enabled. Defaults to true.
  final pulumi.Input<bool?>? enabled,

  /// The backup policy name.
  final pulumi.Input<String?>? name,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The resource ID to back up. Set to back up a single database instead of all databases.
  final pulumi.Input<String?>? resourceId,

  /// How many days to keep the backup before automatic deletion.
  required final pulumi.Input<int> retention,

  /// Backup schedule in CRON format.
  required final pulumi.Input<String> schedule,

  /// The services to back up. For example: databases.
  required final pulumi.Input<List<String>> services,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPolicyId': ?backupPolicyId,
      'enabled': ?enabled,
      'name': ?name,
      'projectId': ?projectId,
      'resourceId': ?resourceId,
      'retention': retention,
      'schedule': schedule,
      'services': services,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPolicyId: pulumi.decodeOptionalInput(
        map['backupPolicyId'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      retention: pulumi.decodeInput(map['retention'], pulumi.decodeInt),
      schedule: pulumi.decodeInput(map['schedule'], pulumi.decodeString),
      services: pulumi.decodeInput(
        map['services'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
