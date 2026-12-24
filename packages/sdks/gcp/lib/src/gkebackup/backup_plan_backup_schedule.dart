// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_plan_backup_schedule_rpo_config.dart';

class const BackupPlanBackupSchedule({
  /// A standard cron string that defines a repeating schedule for
  /// creating Backups via this BackupPlan.
  /// This is mutually exclusive with the rpoConfig field since at most one
  /// schedule can be defined for a BackupPlan.
  /// If this is defined, then backupRetainDays must also be defined.
  final pulumi.Input<String?>? cronSchedule,

  /// This flag denotes whether automatic Backup creation is paused for this BackupPlan.
  final pulumi.Input<bool?>? paused,

  /// Defines the RPO schedule configuration for this BackupPlan. This is mutually
  /// exclusive with the cronSchedule field since at most one schedule can be defined
  /// for a BackupPLan. If this is defined, then backupRetainDays must also be defined.
  /// Structure is documented below.
  final pulumi.Input<BackupPlanBackupScheduleRpoConfig?>? rpoConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cronSchedule': ?cronSchedule,
      'paused': ?paused,
      'rpoConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BackupPlanBackupScheduleRpoConfig,
            Map<String, dynamic>
          >(rpoConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cronSchedule: pulumi.decodeOptionalInput(
        map['cronSchedule'],
        pulumi.decodeString,
      ),
      paused: pulumi.decodeOptionalInput(map['paused'], pulumi.decodeBool),
      rpoConfig: pulumi.decodeOptionalObjectInput(
        map['rpoConfig'],
        BackupPlanBackupScheduleRpoConfig.fromMap,
      ),
    );
  }
}
