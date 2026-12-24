// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// For schedules like: 'recur every month on the 15th' or 'recur every 3 months on the 20th'.
class const AbsoluteMonthlyScheduleResponse({
  /// The date of the month.
  required final pulumi.Input<int> dayOfMonth,

  /// Specifies the number of months between each set of occurrences.
  required final pulumi.Input<int> intervalMonths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfMonth': dayOfMonth,
      'intervalMonths': intervalMonths,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfMonth: pulumi.decodeInput(map['dayOfMonth'], pulumi.decodeInt),
      intervalMonths: pulumi.decodeInput(
        map['intervalMonths'],
        pulumi.decodeInt,
      ),
    );
  }
}
