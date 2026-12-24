// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_recurrence_schedule.dart';
import 'recurrence_frequency.dart';

class const JobRecurrence({
  /// Gets or sets the maximum number of times that the job should run.
  final pulumi.Input<int?>? count,

  /// Gets or sets the time at which the job will complete.
  final pulumi.Input<String?>? endTime,

  /// Gets or sets the frequency of recurrence (second, minute, hour, day, week, month).
  final pulumi.Input<RecurrenceFrequency?>? frequency,

  /// Gets or sets the interval between retries.
  final pulumi.Input<int?>? interval,
  final pulumi.Input<JobRecurrenceSchedule?>? schedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'endTime': ?endTime,
      'frequency':
          ?pulumi.Input.mapOptionalInputValue<RecurrenceFrequency, String>(
            frequency,
            (value) => value.wireValue,
          ),
      'interval': ?interval,
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            JobRecurrenceSchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      frequency: pulumi.decodeEnumOptionalInput(
        map['frequency'],
        RecurrenceFrequency.fromValue,
      ),
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        JobRecurrenceSchedule.fromMap,
      ),
    );
  }
}
