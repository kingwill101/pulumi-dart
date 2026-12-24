// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_plan_backup_rule_standard_schedule.dart';

class const BackupPlanBackupRule({
  /// Configures the duration for which backup data will be kept. The value should be greater than or equal to minimum enforced retention of the backup vault.
  required final pulumi.Input<int> backupRetentionDays,

  /// The unique ID of this `BackupRule`. The `ruleId` is unique per `BackupPlan`.
  required final pulumi.Input<String> ruleId,

  /// StandardSchedule defines a schedule that runs within the confines of a defined window of days.
  /// Structure is documented below.
  required final pulumi.Input<BackupPlanBackupRuleStandardSchedule>
  standardSchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupRetentionDays': backupRetentionDays,
      'ruleId': ruleId,
      'standardSchedule':
          pulumi.Input.mapInputValue<
            BackupPlanBackupRuleStandardSchedule,
            Map<String, dynamic>
          >(standardSchedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupRetentionDays: pulumi.decodeInput(
        map['backupRetentionDays'],
        pulumi.decodeInt,
      ),
      ruleId: pulumi.decodeInput(map['ruleId'], pulumi.decodeString),
      standardSchedule: pulumi.decodeObjectInput(
        map['standardSchedule'],
        BackupPlanBackupRuleStandardSchedule.fromMap,
      ),
    );
  }
}
