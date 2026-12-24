// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'advanced_schedule_monthly_occurrence.dart';

/// The properties of the create Advanced Schedule.
class const AdvancedSchedule({
  /// Days of the month that the job should execute on. Must be between 1 and 31.
  final pulumi.Input<List<int>?>? monthDays,

  /// Occurrences of days within a month.
  final pulumi.Input<List<AdvancedScheduleMonthlyOccurrence>?>?
  monthlyOccurrences,

  /// Days of the week that the job should execute on.
  final pulumi.Input<List<String>?>? weekDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'monthDays': ?monthDays,
      'monthlyOccurrences':
          ?pulumi.Input.mapOptionalInputValue<
            List<AdvancedScheduleMonthlyOccurrence>,
            List<Map<String, dynamic>>
          >(
            monthlyOccurrences,
            (value) =>
                pulumi.Input.encodeList<
                  AdvancedScheduleMonthlyOccurrence,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'weekDays': ?weekDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      monthDays: pulumi.decodeOptionalInput(
        map['monthDays'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      monthlyOccurrences: pulumi.decodeOptionalInput(
        map['monthlyOccurrences'],
        (value) => pulumi.decodeObjectList(
          value,
          AdvancedScheduleMonthlyOccurrence.fromMap,
        ),
      ),
      weekDays: pulumi.decodeOptionalInput(
        map['weekDays'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
