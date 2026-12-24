// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_backup_plan_backup_rule_standard_schedule_backup_window.dart';
import 'get_backup_plan_backup_rule_standard_schedule_week_day_of_month.dart';

class const GetBackupPlanBackupRuleStandardSchedule({
  /// A BackupWindow defines the window of the day during which backup jobs will run. Jobs are queued at the beginning of the window and will be marked as
  /// 'NOT_RUN' if they do not start by the end of the window.
  required final pulumi.Input<
    List<GetBackupPlanBackupRuleStandardScheduleBackupWindow>
  >
  backupWindows,

  /// Specifies days of months like 1, 5, or 14 on which jobs will run.
  required final pulumi.Input<List<int>> daysOfMonths,

  /// Specifies days of week like MONDAY or TUESDAY, on which jobs will run. This is required for 'recurrence_type', 'WEEKLY' and is not applicable otherwise. Possible values: ["DAY_OF_WEEK_UNSPECIFIED", "MONDAY", "TUESDAY", "WEDNESDAY", "THURSDAY", "FRIDAY", "SATURDAY", "SUNDAY"]
  required final pulumi.Input<List<String>> daysOfWeeks,

  /// Specifies frequency for hourly backups. An hourly frequency of 2 means jobs will run every 2 hours from start time till end time defined.
  /// This is required for 'recurrence_type', 'HOURLY' and is not applicable otherwise.
  required final pulumi.Input<int> hourlyFrequency,

  /// Specifies values of months Possible values: ["MONTH_UNSPECIFIED", "JANUARY", "FEBRUARY", "MARCH", "APRIL", "MAY", "JUNE", "JULY", "AUGUST", "SEPTEMBER", "OCTOBER", "NOVEMBER", "DECEMBER"]
  required final pulumi.Input<List<String>> months,

  /// RecurrenceType enumerates the applicable periodicity for the schedule. Possible values: ["HOURLY", "DAILY", "WEEKLY", "MONTHLY", "YEARLY"]
  required final pulumi.Input<String> recurrenceType,

  /// The time zone to be used when interpreting the schedule.
  required final pulumi.Input<String> timeZone,

  /// Specifies a week day of the month like FIRST SUNDAY or LAST MONDAY, on which jobs will run.
  required final pulumi.Input<
    List<GetBackupPlanBackupRuleStandardScheduleWeekDayOfMonth>
  >
  weekDayOfMonths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupWindows':
          pulumi.Input.mapInputValue<
            List<GetBackupPlanBackupRuleStandardScheduleBackupWindow>,
            List<Map<String, dynamic>>
          >(
            backupWindows,
            (value) =>
                pulumi.Input.encodeList<
                  GetBackupPlanBackupRuleStandardScheduleBackupWindow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'daysOfMonths': daysOfMonths,
      'daysOfWeeks': daysOfWeeks,
      'hourlyFrequency': hourlyFrequency,
      'months': months,
      'recurrenceType': recurrenceType,
      'timeZone': timeZone,
      'weekDayOfMonths':
          pulumi.Input.mapInputValue<
            List<GetBackupPlanBackupRuleStandardScheduleWeekDayOfMonth>,
            List<Map<String, dynamic>>
          >(
            weekDayOfMonths,
            (value) =>
                pulumi.Input.encodeList<
                  GetBackupPlanBackupRuleStandardScheduleWeekDayOfMonth,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupWindows: pulumi.decodeInput(
        map['backupWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackupPlanBackupRuleStandardScheduleBackupWindow.fromMap,
        ),
      ),
      daysOfMonths: pulumi.decodeInput(
        map['daysOfMonths'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      daysOfWeeks: pulumi.decodeInput(
        map['daysOfWeeks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hourlyFrequency: pulumi.decodeInput(
        map['hourlyFrequency'],
        pulumi.decodeInt,
      ),
      months: pulumi.decodeInput(
        map['months'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      recurrenceType: pulumi.decodeInput(
        map['recurrenceType'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeInput(map['timeZone'], pulumi.decodeString),
      weekDayOfMonths: pulumi.decodeInput(
        map['weekDayOfMonths'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackupPlanBackupRuleStandardScheduleWeekDayOfMonth.fromMap,
        ),
      ),
    );
  }
}
