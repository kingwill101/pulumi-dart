// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recurrence_frequency.dart';
import 'week_day.dart';

/// Recurrence pattern of a lab schedule.
class const RecurrencePattern({
  /// When the recurrence will expire. This date is inclusive.
  required final pulumi.Input<String> expirationDate,

  /// The frequency of the recurrence.
  required final pulumi.Input<RecurrenceFrequency> frequency,

  /// The interval to invoke the schedule on. For example, interval = 2 and RecurrenceFrequency.Daily will run every 2 days. When no interval is supplied, an interval of 1 is used.
  final pulumi.Input<int?>? interval,

  /// The week days the schedule runs. Used for when the Frequency is set to Weekly.
  final pulumi.Input<List<WeekDay>?>? weekDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationDate': expirationDate,
      'frequency': pulumi.Input.mapInputValue<RecurrenceFrequency, String>(
        frequency,
        (value) => value.wireValue,
      ),
      'interval': ?interval,
      'weekDays':
          ?pulumi.Input.mapOptionalInputValue<List<WeekDay>, List<String>>(
            weekDays,
            (value) => pulumi.Input.encodeList<WeekDay, String>(
              value,
              (value) => value.wireValue,
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationDate: pulumi.decodeInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      frequency: pulumi.decodeEnumInput(
        map['frequency'],
        RecurrenceFrequency.fromValue,
      ),
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
      weekDays: pulumi.decodeOptionalInput(
        map['weekDays'],
        (value) => pulumi.decodeEnumList(value, WeekDay.fromValue),
      ),
    );
  }
}
