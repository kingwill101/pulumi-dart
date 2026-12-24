// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Monthly recurrence object.
class const MonthlyRecurrenceResponse({
  /// Specifies the values for monthly recurrence pattern.
  required final pulumi.Input<List<int>> daysOfMonth,

  /// End time for recurrence.
  final pulumi.Input<String?>? endTime,

  /// Specifies when the recurrence should be applied.
  /// Expected value is 'Monthly'.
  required final pulumi.Input<String> recurrenceType,

  /// Start time for recurrence.
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfMonth': daysOfMonth,
      'endTime': ?endTime,
      'recurrenceType': recurrenceType,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfMonth: pulumi.decodeInput(
        map['daysOfMonth'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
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
