import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering BackupPolicy resources.
class const BackupPolicyState({
  /// The backup policy ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? backupPolicyId,

  /// The policy creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// Whether the policy is enabled. Defaults to true.
  final pulumi.Input<bool?>? enabled,

  /// The backup policy name.
  final pulumi.Input<String?>? name,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The resource ID to back up. Set to back up a single database instead of all databases.
  final pulumi.Input<String?>? resourceId,

  /// How many days to keep the backup before automatic deletion.
  final pulumi.Input<int?>? retention,

  /// Backup schedule in CRON format.
  final pulumi.Input<String?>? schedule,

  /// The services to back up. For example: databases.
  final pulumi.Input<List<String>?>? services,

  /// The policy last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPolicyId': ?backupPolicyId,
      'createdAt': ?createdAt,
      'enabled': ?enabled,
      'name': ?name,
      'projectId': ?projectId,
      'resourceId': ?resourceId,
      'retention': ?retention,
      'schedule': ?schedule,
      'services': ?services,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPolicyId: pulumi.decodeOptionalInput(
        map['backupPolicyId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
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
      retention: pulumi.decodeOptionalInput(map['retention'], pulumi.decodeInt),
      schedule: pulumi.decodeOptionalInput(
        map['schedule'],
        pulumi.decodeString,
      ),
      services: pulumi.decodeOptionalInput(
        map['services'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
