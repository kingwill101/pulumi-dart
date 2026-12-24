// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Weekly recurrence object.
class const WeeklyRecurrenceResponse({
  /// Specifies the values for weekly recurrence pattern.
  required final pulumi.Input<List<String>> daysOfWeek,

  /// End time for recurrence.
  final pulumi.Input<String?>? endTime,

  /// Specifies when the recurrence should be applied.
  /// Expected value is 'Weekly'.
  required final pulumi.Input<String> recurrenceType,

  /// Start time for recurrence.
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfWeek': daysOfWeek,
      'endTime': ?endTime,
      'recurrenceType': recurrenceType,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfWeek: pulumi.decodeInput(
        map['daysOfWeek'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      recurrenceType: pulumi.decodeInput(
        map['recurrenceType'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
