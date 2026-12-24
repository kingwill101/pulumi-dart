// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_plan_backup_rule_standard_schedule_backup_window.dart';
import 'backup_plan_backup_rule_standard_schedule_week_day_of_month.dart';

class const BackupPlanBackupRuleStandardSchedule({
  /// A BackupWindow defines the window of the day during which backup jobs will run. Jobs are queued at the beginning of the window and will be marked as
  /// `NOT_RUN` if they do not start by the end of the window.
  /// Structure is documented below.
  final pulumi.Input<BackupPlanBackupRuleStandardScheduleBackupWindow?>?
  backupWindow,

  /// Specifies days of months like 1, 5, or 14 on which jobs will run.
  final pulumi.Input<List<int>?>? daysOfMonths,

  /// Specifies days of week like MONDAY or TUESDAY, on which jobs will run. This is required for `recurrenceType`, `WEEKLY` and is not applicable otherwise.
  /// Each value may be one of: `DAY_OF_WEEK_UNSPECIFIED`, `MONDAY`, `TUESDAY`, `WEDNESDAY`, `THURSDAY`, `FRIDAY`, `SATURDAY`, `SUNDAY`.
  final pulumi.Input<List<String>?>? daysOfWeeks,

  /// Specifies frequency for hourly backups. An hourly frequency of 2 means jobs will run every 2 hours from start time till end time defined.
  /// This is required for `recurrenceType`, `HOURLY` and is not applicable otherwise.
  final pulumi.Input<int?>? hourlyFrequency,

  /// Specifies values of months
  /// Each value may be one of: `MONTH_UNSPECIFIED`, `JANUARY`, `FEBRUARY`, `MARCH`, `APRIL`, `MAY`, `JUNE`, `JULY`, `AUGUST`, `SEPTEMBER`, `OCTOBER`, `NOVEMBER`, `DECEMBER`.
  final pulumi.Input<List<String>?>? months,

  /// RecurrenceType enumerates the applicable periodicity for the schedule.
  /// Possible values are: `HOURLY`, `DAILY`, `WEEKLY`, `MONTHLY`, `YEARLY`.
  required final pulumi.Input<String> recurrenceType,

  /// The time zone to be used when interpreting the schedule.
  required final pulumi.Input<String> timeZone,

  /// Specifies a week day of the month like FIRST SUNDAY or LAST MONDAY, on which jobs will run.
  /// Structure is documented below.
  final pulumi.Input<BackupPlanBackupRuleStandardScheduleWeekDayOfMonth?>?
  weekDayOfMonth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupWindow':
          ?pulumi.Input.mapOptionalInputValue<
            BackupPlanBackupRuleStandardScheduleBackupWindow,
            Map<String, dynamic>
          >(backupWindow, (value) => value.toMap()),
      'daysOfMonths': ?daysOfMonths,
      'daysOfWeeks': ?daysOfWeeks,
      'hourlyFrequency': ?hourlyFrequency,
      'months': ?months,
      'recurrenceType': recurrenceType,
      'timeZone': timeZone,
      'weekDayOfMonth':
          ?pulumi.Input.mapOptionalInputValue<
            BackupPlanBackupRuleStandardScheduleWeekDayOfMonth,
            Map<String, dynamic>
          >(weekDayOfMonth, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupWindow: pulumi.decodeOptionalObjectInput(
        map['backupWindow'],
        BackupPlanBackupRuleStandardScheduleBackupWindow.fromMap,
      ),
      daysOfMonths: pulumi.decodeOptionalInput(
        map['daysOfMonths'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      daysOfWeeks: pulumi.decodeOptionalInput(
        map['daysOfWeeks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hourlyFrequency: pulumi.decodeOptionalInput(
        map['hourlyFrequency'],
        pulumi.decodeInt,
      ),
      months: pulumi.decodeOptionalInput(
        map['months'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      recurrenceType: pulumi.decodeInput(
        map['recurrenceType'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeInput(map['timeZone'], pulumi.decodeString),
      weekDayOfMonth: pulumi.decodeOptionalObjectInput(
        map['weekDayOfMonth'],
        BackupPlanBackupRuleStandardScheduleWeekDayOfMonth.fromMap,
      ),
    );
  }
}
