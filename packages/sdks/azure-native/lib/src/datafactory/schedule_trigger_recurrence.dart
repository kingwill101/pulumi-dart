// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recurrence_schedule.dart';

/// The workflow trigger recurrence.
class const ScheduleTriggerRecurrence({
  /// The end time.
  final pulumi.Input<String?>? endTime,

  /// The frequency.
  final pulumi.Input<dynamic>? frequency,

  /// The interval.
  final pulumi.Input<int?>? interval,

  /// The recurrence schedule.
  final pulumi.Input<RecurrenceSchedule?>? schedule,

  /// The start time.
  final pulumi.Input<String?>? startTime,

  /// The time zone.
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'frequency': ?frequency,
      'interval': ?interval,
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            RecurrenceSchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'startTime': ?startTime,
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      frequency: pulumi.decodeOptionalInput(map['frequency'], (value) => value),
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        RecurrenceSchedule.fromMap,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
