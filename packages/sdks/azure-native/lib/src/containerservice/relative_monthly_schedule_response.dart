// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// For schedules like: 'recur every month on the first Monday' or 'recur every 3 months on last Friday'.
class const RelativeMonthlyScheduleResponse({
  /// Specifies on which day of the week the maintenance occurs.
  required final pulumi.Input<String> dayOfWeek,

  /// Specifies the number of months between each set of occurrences.
  required final pulumi.Input<int> intervalMonths,

  /// The week index. Specifies on which week of the month the dayOfWeek applies.
  required final pulumi.Input<String> weekIndex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': dayOfWeek,
      'intervalMonths': intervalMonths,
      'weekIndex': weekIndex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeInput(map['dayOfWeek'], pulumi.decodeString),
      intervalMonths: pulumi.decodeInput(
        map['intervalMonths'],
        pulumi.decodeInt,
      ),
      weekIndex: pulumi.decodeInput(map['weekIndex'], pulumi.decodeString),
    );
  }
}
