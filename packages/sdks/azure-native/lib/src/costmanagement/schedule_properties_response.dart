// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of the schedule.
class const SchedulePropertiesResponse({
  /// UTC day on which cost analysis data will be emailed. Must be between 1 and 31. This property is applicable when frequency is Monthly and overrides weeksOfMonth or daysOfWeek.
  final pulumi.Input<int?>? dayOfMonth,

  /// Day names in english on which cost analysis data will be emailed. This property is applicable when frequency is Weekly or Monthly.
  final pulumi.Input<List<String>?>? daysOfWeek,

  /// The end date and time of the scheduled action (UTC).
  required final pulumi.Input<String> endDate,

  /// Frequency of the schedule.
  required final pulumi.Input<String> frequency,

  /// UTC time at which cost analysis data will be emailed.
  final pulumi.Input<int?>? hourOfDay,

  /// The start date and time of the scheduled action (UTC).
  required final pulumi.Input<String> startDate,

  /// Weeks in which cost analysis data will be emailed. This property is applicable when frequency is Monthly and used in combination with daysOfWeek.
  final pulumi.Input<List<String>?>? weeksOfMonth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfMonth': ?dayOfMonth,
      'daysOfWeek': ?daysOfWeek,
      'endDate': endDate,
      'frequency': frequency,
      'hourOfDay': ?hourOfDay,
      'startDate': startDate,
      'weeksOfMonth': ?weeksOfMonth,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfMonth: pulumi.decodeOptionalInput(
        map['dayOfMonth'],
        pulumi.decodeInt,
      ),
      daysOfWeek: pulumi.decodeOptionalInput(
        map['daysOfWeek'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      endDate: pulumi.decodeInput(map['endDate'], pulumi.decodeString),
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeString),
      hourOfDay: pulumi.decodeOptionalInput(map['hourOfDay'], pulumi.decodeInt),
      startDate: pulumi.decodeInput(map['startDate'], pulumi.decodeString),
      weeksOfMonth: pulumi.decodeOptionalInput(
        map['weeksOfMonth'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
