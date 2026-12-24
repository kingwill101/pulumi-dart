// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// For schedules like: 'recur every day' or 'recur every 3 days'.
class const DailyScheduleResponse({
  /// Specifies the number of days between each set of occurrences.
  required final pulumi.Input<int> intervalDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'intervalDays': intervalDays};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      intervalDays: pulumi.decodeInput(map['intervalDays'], pulumi.decodeInt),
    );
  }
}
