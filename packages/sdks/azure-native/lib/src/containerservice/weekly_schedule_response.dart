// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// For schedules like: 'recur every Monday' or 'recur every 3 weeks on Wednesday'.
class const WeeklyScheduleResponse({
  /// Specifies on which day of the week the maintenance occurs.
  required final pulumi.Input<String> dayOfWeek,

  /// Specifies the number of weeks between each set of occurrences.
  required final pulumi.Input<int> intervalWeeks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': dayOfWeek,
      'intervalWeeks': intervalWeeks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeInput(map['dayOfWeek'], pulumi.decodeString),
      intervalWeeks: pulumi.decodeInput(map['intervalWeeks'], pulumi.decodeInt),
    );
  }
}
