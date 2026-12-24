// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'day.dart';

/// Schedule based backup criteria
class const ScheduleBasedBackupCriteria({
  /// it contains absolute values like "AllBackup" / "FirstOfDay" / "FirstOfWeek" / "FirstOfMonth"
  /// and should be part of AbsoluteMarker enum
  final pulumi.Input<List<dynamic>?>? absoluteCriteria,

  /// This is day of the month from 1 to 28 other wise last of month
  final pulumi.Input<List<Day>?>? daysOfMonth,

  /// It should be Sunday/Monday/T..../Saturday
  final pulumi.Input<List<dynamic>?>? daysOfTheWeek,

  /// It should be January/February/....../December
  final pulumi.Input<List<dynamic>?>? monthsOfYear,

  /// Type of the specific object - used for deserializing
  /// Expected value is 'ScheduleBasedBackupCriteria'.
  required final pulumi.Input<String> objectType,

  /// List of schedule times for backup
  final pulumi.Input<List<String>?>? scheduleTimes,

  /// It should be First/Second/Third/Fourth/Last
  final pulumi.Input<List<dynamic>?>? weeksOfTheMonth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'absoluteCriteria': ?absoluteCriteria,
      'daysOfMonth':
          ?pulumi.Input.mapOptionalInputValue<
            List<Day>,
            List<Map<String, dynamic>>
          >(
            daysOfMonth,
            (value) => pulumi.Input.encodeList<Day, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'daysOfTheWeek': ?daysOfTheWeek,
      'monthsOfYear': ?monthsOfYear,
      'objectType': objectType,
      'scheduleTimes': ?scheduleTimes,
      'weeksOfTheMonth': ?weeksOfTheMonth,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      absoluteCriteria: pulumi.decodeOptionalInput(
        map['absoluteCriteria'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      daysOfMonth: pulumi.decodeOptionalInput(
        map['daysOfMonth'],
        (value) => pulumi.decodeObjectList(value, Day.fromMap),
      ),
      daysOfTheWeek: pulumi.decodeOptionalInput(
        map['daysOfTheWeek'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      monthsOfYear: pulumi.decodeOptionalInput(
        map['monthsOfYear'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
      scheduleTimes: pulumi.decodeOptionalInput(
        map['scheduleTimes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      weeksOfTheMonth: pulumi.decodeOptionalInput(
        map['weeksOfTheMonth'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
