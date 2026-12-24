// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Daily recurrence object.
class const DailyRecurrenceResponse({
  /// End time for recurrence.
  final pulumi.Input<String?>? endTime,

  /// Specifies when the recurrence should be applied.
  /// Expected value is 'Daily'.
  required final pulumi.Input<String> recurrenceType,

  /// Start time for recurrence.
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'recurrenceType': recurrenceType,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
