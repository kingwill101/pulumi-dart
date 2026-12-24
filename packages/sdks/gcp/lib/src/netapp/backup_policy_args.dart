// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_netapp_backup_policy_backup_policy_args_doc}
/// The set of arguments for BackupPolicy.
/// {@endtemplate}
/// {@macro pulumi_netapp_backup_policy_backup_policy_args_doc}
class const BackupPolicyArgs({
  /// Number of daily backups to keep. Note that the minimum daily backup limit is 2.
  required final pulumi.Input<int> dailyBackupLimit,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of this resource.
  final pulumi.Input<String?>? description,

  /// If enabled, make backups automatically according to the schedules.
  /// This will be applied to all volumes that have this policy attached and enforced on volume level.
  final pulumi.Input<bool?>? enabled,

  /// Labels as key value pairs. Example: `{ "owner": "Bob", "department": "finance", "purpose": "testing" }`.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Name of the region for the policy to apply to.
  required final pulumi.Input<String> location,

  /// Number of monthly backups to keep. Note that the sum of daily, weekly and monthly backups should be greater than 1.
  required final pulumi.Input<int> monthlyBackupLimit,

  /// The name of the backup policy. Needs to be unique per location.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Number of weekly backups to keep. Note that the sum of daily, weekly and monthly backups should be greater than 1.
  required final pulumi.Input<int> weeklyBackupLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailyBackupLimit': dailyBackupLimit,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'enabled': ?enabled,
      'labels': ?labels,
      'location': location,
      'monthlyBackupLimit': monthlyBackupLimit,
      'name': ?name,
      'project': ?project,
      'weeklyBackupLimit': weeklyBackupLimit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailyBackupLimit: pulumi.decodeInput(
        map['dailyBackupLimit'],
        pulumi.decodeInt,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      monthlyBackupLimit: pulumi.decodeInput(
        map['monthlyBackupLimit'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      weeklyBackupLimit: pulumi.decodeInput(
        map['weeklyBackupLimit'],
        pulumi.decodeInt,
      ),
    );
  }
}
