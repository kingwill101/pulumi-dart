// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_plan_backup_config.dart';
import 'backup_plan_backup_schedule.dart';
import 'backup_plan_retention_policy.dart';

/// {@template pulumi_gkebackup_backup_plan_backup_plan_args_doc}
/// The set of arguments for BackupPlan.
/// {@endtemplate}
/// {@macro pulumi_gkebackup_backup_plan_backup_plan_args_doc}
class const BackupPlanArgs({
  /// Defines the configuration of Backups created via this BackupPlan.
  /// Structure is documented below.
  final pulumi.Input<BackupPlanBackupConfig?>? backupConfig,

  /// Defines a schedule for automatic Backup creation via this BackupPlan.
  /// Structure is documented below.
  final pulumi.Input<BackupPlanBackupSchedule?>? backupSchedule,

  /// The source cluster from which Backups will be created via this BackupPlan.
  required final pulumi.Input<String> cluster,

  /// This flag indicates whether this BackupPlan has been deactivated.
  /// Setting this field to True locks the BackupPlan such that no further updates will be allowed
  /// (except deletes), including the deactivated field itself. It also prevents any new Backups
  /// from being created via this BackupPlan (including scheduled Backups).
  final pulumi.Input<bool?>? deactivated,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// User specified descriptive string for this BackupPlan.
  final pulumi.Input<String?>? description,

  /// Description: A set of custom labels supplied by the user.
  /// A list of key-&gt;value pairs.
  /// Example: { "name": "wrench", "mass": "1.3kg", "count": "3" }.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The region of the Backup Plan.
  required final pulumi.Input<String> location,

  /// The full name of the BackupPlan Resource.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// RetentionPolicy governs lifecycle of Backups created under this plan.
  /// Structure is documented below.
  final pulumi.Input<BackupPlanRetentionPolicy?>? retentionPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BackupPlanBackupConfig,
            Map<String, dynamic>
          >(backupConfig, (value) => value.toMap()),
      'backupSchedule':
          ?pulumi.Input.mapOptionalInputValue<
            BackupPlanBackupSchedule,
            Map<String, dynamic>
          >(backupSchedule, (value) => value.toMap()),
      'cluster': cluster,
      'deactivated': ?deactivated,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'labels': ?labels,
      'location': location,
      'name': ?name,
      'project': ?project,
      'retentionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            BackupPlanRetentionPolicy,
            Map<String, dynamic>
          >(retentionPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupConfig: pulumi.decodeOptionalObjectInput(
        map['backupConfig'],
        BackupPlanBackupConfig.fromMap,
      ),
      backupSchedule: pulumi.decodeOptionalObjectInput(
        map['backupSchedule'],
        BackupPlanBackupSchedule.fromMap,
      ),
      cluster: pulumi.decodeInput(map['cluster'], pulumi.decodeString),
      deactivated: pulumi.decodeOptionalInput(
        map['deactivated'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      retentionPolicy: pulumi.decodeOptionalObjectInput(
        map['retentionPolicy'],
        BackupPlanRetentionPolicy.fromMap,
      ),
    );
  }
}
