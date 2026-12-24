// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackupPlanBackupRuleStandardScheduleWeekDayOfMonth({
  /// Specifies the day of the week.
  /// Possible values are: `DAY_OF_WEEK_UNSPECIFIED`, `MONDAY`, `TUESDAY`, `WEDNESDAY`, `THURSDAY`, `FRIDAY`, `SATURDAY`, `SUNDAY`.
  required final pulumi.Input<String> dayOfWeek,

  /// WeekOfMonth enumerates possible weeks in the month, e.g. the first, third, or last week of the month.
  /// Possible values are: `WEEK_OF_MONTH_UNSPECIFIED`, `FIRST`, `SECOND`, `THIRD`, `FOURTH`, `LAST`.
  required final pulumi.Input<String> weekOfMonth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': dayOfWeek,
      'weekOfMonth': weekOfMonth,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeInput(map['dayOfWeek'], pulumi.decodeString),
      weekOfMonth: pulumi.decodeInput(map['weekOfMonth'], pulumi.decodeString),
    );
  }
}
