// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertProcessingRuleSuppressionScheduleRecurrenceMonthly({
  /// Specifies a list of dayOfMonth to recurrence. Possible values are integers between `1` - `31`.
  required final pulumi.Input<List<int>> daysOfMonths,

  /// Specifies the recurrence end time (H:M:S).
  final pulumi.Input<String?>? endTime,

  /// Specifies the recurrence start time (H:M:S).
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfMonths': daysOfMonths,
      'endTime': ?endTime,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfMonths: pulumi.decodeInput(
        map['daysOfMonths'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
