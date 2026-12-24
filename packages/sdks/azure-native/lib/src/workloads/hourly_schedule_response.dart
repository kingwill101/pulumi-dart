// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Hourly schedule.
class const HourlyScheduleResponse({
  /// Interval at which backup needs to be triggered. For hourly the value
  /// can be 4/6/8/12
  final pulumi.Input<int?>? interval,

  /// To specify duration of the backup window
  final pulumi.Input<int?>? scheduleWindowDuration,

  /// To specify start time of the backup window
  final pulumi.Input<String?>? scheduleWindowStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'interval': ?interval,
      'scheduleWindowDuration': ?scheduleWindowDuration,
      'scheduleWindowStartTime': ?scheduleWindowStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
      scheduleWindowDuration: pulumi.decodeOptionalInput(
        map['scheduleWindowDuration'],
        pulumi.decodeInt,
      ),
      scheduleWindowStartTime: pulumi.decodeOptionalInput(
        map['scheduleWindowStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
