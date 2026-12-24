// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ComputeRecurrenceScheduleResponse({
  /// [Required] List of hours for the schedule.
  required final pulumi.Input<List<int>> hours,

  /// [Required] List of minutes for the schedule.
  required final pulumi.Input<List<int>> minutes,

  /// List of month days for the schedule
  final pulumi.Input<List<int>?>? monthDays,

  /// List of days for the schedule.
  final pulumi.Input<List<String>?>? weekDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hours': hours,
      'minutes': minutes,
      'monthDays': ?monthDays,
      'weekDays': ?weekDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hours: pulumi.decodeInput(
        map['hours'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      minutes: pulumi.decodeInput(
        map['minutes'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      monthDays: pulumi.decodeOptionalInput(
        map['monthDays'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      weekDays: pulumi.decodeOptionalInput(
        map['weekDays'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
