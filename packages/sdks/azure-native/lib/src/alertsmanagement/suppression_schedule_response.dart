// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Schedule for a given suppression configuration.
class const SuppressionScheduleResponse({
  /// End date for suppression
  final pulumi.Input<String?>? endDate,

  /// End date for suppression
  final pulumi.Input<String?>? endTime,

  /// Specifies the values for recurrence pattern
  final pulumi.Input<List<int>?>? recurrenceValues,

  /// Start date for suppression
  final pulumi.Input<String?>? startDate,

  /// Start time for suppression
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endDate': ?endDate,
      'endTime': ?endTime,
      'recurrenceValues': ?recurrenceValues,
      'startDate': ?startDate,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endDate: pulumi.decodeOptionalInput(map['endDate'], pulumi.decodeString),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      recurrenceValues: pulumi.decodeOptionalInput(
        map['recurrenceValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      startDate: pulumi.decodeOptionalInput(
        map['startDate'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
