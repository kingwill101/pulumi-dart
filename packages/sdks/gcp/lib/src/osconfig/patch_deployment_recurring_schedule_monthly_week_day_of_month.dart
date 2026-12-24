// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PatchDeploymentRecurringScheduleMonthlyWeekDayOfMonth({
  /// A day of the week.
  /// Possible values are: `MONDAY`, `TUESDAY`, `WEDNESDAY`, `THURSDAY`, `FRIDAY`, `SATURDAY`, `SUNDAY`.
  required final pulumi.Input<String> dayOfWeek,

  /// Represents the number of days before or after the given week day of month that the patch deployment is scheduled for.
  final pulumi.Input<int?>? dayOffset,

  /// Week number in a month. 1-4 indicates the 1st to 4th week of the month. -1 indicates the last week of the month.
  required final pulumi.Input<int> weekOrdinal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': dayOfWeek,
      'dayOffset': ?dayOffset,
      'weekOrdinal': weekOrdinal,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeInput(map['dayOfWeek'], pulumi.decodeString),
      dayOffset: pulumi.decodeOptionalInput(map['dayOffset'], pulumi.decodeInt),
      weekOrdinal: pulumi.decodeInput(map['weekOrdinal'], pulumi.decodeInt),
    );
  }
}
