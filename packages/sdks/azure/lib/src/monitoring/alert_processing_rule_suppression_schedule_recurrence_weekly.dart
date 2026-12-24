// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertProcessingRuleSuppressionScheduleRecurrenceWeekly({
  /// Specifies a list of dayOfWeek to recurrence. Possible values are `Sunday`, `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday`, and `Saturday`.
  required final pulumi.Input<List<String>> daysOfWeeks,

  /// Specifies the recurrence end time (H:M:S).
  final pulumi.Input<String?>? endTime,

  /// Specifies the recurrence start time (H:M:S).
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfWeeks': daysOfWeeks,
      'endTime': ?endTime,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfWeeks: pulumi.decodeInput(
        map['daysOfWeeks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
