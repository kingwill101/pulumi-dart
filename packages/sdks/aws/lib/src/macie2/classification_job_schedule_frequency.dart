// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClassificationJobScheduleFrequency({
  /// Whether to run the job on a daily recurrence pattern.
  final pulumi.Input<bool?>? dailySchedule,

  /// Day of the month on which to run the job for a monthly recurrence pattern.
  final pulumi.Input<int?>? monthlySchedule,

  /// Day of the week on which to run the job for a weekly recurrence pattern.
  final pulumi.Input<String?>? weeklySchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailySchedule': ?dailySchedule,
      'monthlySchedule': ?monthlySchedule,
      'weeklySchedule': ?weeklySchedule,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailySchedule: pulumi.decodeOptionalInput(
        map['dailySchedule'],
        pulumi.decodeBool,
      ),
      monthlySchedule: pulumi.decodeOptionalInput(
        map['monthlySchedule'],
        pulumi.decodeInt,
      ),
      weeklySchedule: pulumi.decodeOptionalInput(
        map['weeklySchedule'],
        pulumi.decodeString,
      ),
    );
  }
}
