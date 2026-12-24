// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_schedule_day.dart';

class const JobRecurrenceScheduleMonthlyOccurrence({
  /// Gets or sets the day. Must be one of monday, tuesday, wednesday, thursday, friday, saturday, sunday.
  final pulumi.Input<JobScheduleDay?>? day,

  /// Gets or sets the occurrence. Must be between -5 and 5.
  final pulumi.Input<int?>? occurrence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'day': ?pulumi.Input.mapOptionalInputValue<JobScheduleDay, String>(
        day,
        (value) => value.wireValue,
      ),
      'occurrence': ?occurrence,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeEnumOptionalInput(map['day'], JobScheduleDay.fromValue),
      occurrence: pulumi.decodeOptionalInput(
        map['occurrence'],
        pulumi.decodeInt,
      ),
    );
  }
}
