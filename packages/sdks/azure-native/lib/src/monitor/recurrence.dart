// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recurrence_frequency.dart';
import 'recurrent_schedule.dart';

/// The repeating times at which this profile begins. This element is not used if the FixedDate element is used.
class const Recurrence({
  /// the recurrence frequency. How often the schedule profile should take effect. This value must be Week, meaning each week will have the same set of profiles. For example, to set a daily schedule, set **schedule** to every day of the week. The frequency property specifies that the schedule is repeated weekly.
  required final pulumi.Input<RecurrenceFrequency> frequency,

  /// the scheduling constraints for when the profile begins.
  required final pulumi.Input<RecurrentSchedule> schedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frequency': pulumi.Input.mapInputValue<RecurrenceFrequency, String>(
        frequency,
        (value) => value.wireValue,
      ),
      'schedule':
          pulumi.Input.mapInputValue<RecurrentSchedule, Map<String, dynamic>>(
            schedule,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequency: pulumi.decodeEnumInput(
        map['frequency'],
        RecurrenceFrequency.fromValue,
      ),
      schedule: pulumi.decodeObjectInput(
        map['schedule'],
        RecurrentSchedule.fromMap,
      ),
    );
  }
}
