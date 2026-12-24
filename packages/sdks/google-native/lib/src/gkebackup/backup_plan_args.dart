// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_config.dart';
import 'retention_policy.dart';
import 'schedule.dart';

/// {@template pulumi_gkebackup_v1_backup_plan_args_doc}
/// The set of arguments for BackupPlan.
/// {@endtemplate}
/// {@macro pulumi_gkebackup_v1_backup_plan_args_doc}
class const BackupPlanArgs({
  /// Optional. Defines the configuration of Backups created via this BackupPlan.
  final pulumi.Input<BackupConfig?>? backupConfig,

  /// Required. The client-provided short name for the BackupPlan resource. This name must: - be between 1 and 63 characters long (inclusive) - consist of only lower-case ASCII letters, numbers, and dashes - start with a lower-case letter - end with a lower-case letter or number - be unique within the set of BackupPlans in this location
  required final pulumi.Input<String> backupPlanId,

  /// Optional. Defines a schedule for automatic Backup creation via this BackupPlan.
  final pulumi.Input<Schedule?>? backupSchedule,

  /// Immutable. The source cluster from which Backups will be created via this BackupPlan. Valid formats: - `projects/*/locations/*/clusters/*` - `projects/*/zones/*/clusters/*`
  required final pulumi.Input<String> cluster,

  /// Optional. This flag indicates whether this BackupPlan has been deactivated. Setting this field to True locks the BackupPlan such that no further updates will be allowed (except deletes), including the deactivated field itself. It also prevents any new Backups from being created via this BackupPlan (including scheduled Backups). Default: False
  final pulumi.Input<bool?>? deactivated,

  /// Optional. User specified descriptive string for this BackupPlan.
  final pulumi.Input<String?>? description,

  /// Optional. A set of custom labels supplied by user.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// Optional. RetentionPolicy governs lifecycle of Backups created under this plan.
  final pulumi.Input<RetentionPolicy?>? retentionPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BackupConfig,
            Map<String, dynamic>
          >(backupConfig, (value) => value.toMap()),
      'backupPlanId': backupPlanId,
      'backupSchedule':
          ?pulumi.Input.mapOptionalInputValue<Schedule, Map<String, dynamic>>(
            backupSchedule,
            (value) => value.toMap(),
          ),
      'cluster': cluster,
      'deactivated': ?deactivated,
      'description': ?description,
      'labels': ?labels,
      'location': ?location,
      'project': ?project,
      'retentionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            RetentionPolicy,
            Map<String, dynamic>
          >(retentionPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupConfig: pulumi.decodeOptionalObjectInput(
        map['backupConfig'],
        BackupConfig.fromMap,
      ),
      backupPlanId: pulumi.decodeInput(
        map['backupPlanId'],
        pulumi.decodeString,
      ),
      backupSchedule: pulumi.decodeOptionalObjectInput(
        map['backupSchedule'],
        Schedule.fromMap,
      ),
      cluster: pulumi.decodeInput(map['cluster'], pulumi.decodeString),
      deactivated: pulumi.decodeOptionalInput(
        map['deactivated'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      retentionPolicy: pulumi.decodeOptionalObjectInput(
        map['retentionPolicy'],
        RetentionPolicy.fromMap,
      ),
    );
  }
}
