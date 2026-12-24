// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_backup_plan_backup_rule_standard_schedule.dart';

class const GetBackupPlanBackupRule({
  /// Configures the duration for which backup data will be kept. The value should be greater than or equal to minimum enforced retention of the backup vault.
  required final pulumi.Input<int> backupRetentionDays,

  /// The unique ID of this 'BackupRule'. The 'rule_id' is unique per 'BackupPlan'.
  required final pulumi.Input<String> ruleId,

  /// StandardSchedule defines a schedule that runs within the confines of a defined window of days.
  required final pulumi.Input<List<GetBackupPlanBackupRuleStandardSchedule>>
  standardSchedules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupRetentionDays': backupRetentionDays,
      'ruleId': ruleId,
      'standardSchedules':
          pulumi.Input.mapInputValue<
            List<GetBackupPlanBackupRuleStandardSchedule>,
            List<Map<String, dynamic>>
          >(
            standardSchedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetBackupPlanBackupRuleStandardSchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupRetentionDays: pulumi.decodeInput(
        map['backupRetentionDays'],
        pulumi.decodeInt,
      ),
      ruleId: pulumi.decodeInput(map['ruleId'], pulumi.decodeString),
      standardSchedules: pulumi.decodeInput(
        map['standardSchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackupPlanBackupRuleStandardSchedule.fromMap,
        ),
      ),
    );
  }
}
