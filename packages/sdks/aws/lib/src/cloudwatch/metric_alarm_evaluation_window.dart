// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_alarm_evaluation_window_wall_clock_window.dart';

class const MetricAlarmEvaluationWindow({
  /// Aligns the evaluated range to fixed clock boundaries that match the alarm's `period` (for example the top of the hour, midnight, or the start of the calendar week), instead of the default rolling sliding window. Only alarms with a `period` of `60`, `300`, `3600`, `86400`, or `604800` seconds support a wall clock window. See `wallClockWindow` below.
  required final pulumi.Input<MetricAlarmEvaluationWindowWallClockWindow>
  wallClockWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'wallClockWindow':
          pulumi.Input.mapInputValue<
            MetricAlarmEvaluationWindowWallClockWindow,
            Map<String, dynamic>
          >(wallClockWindow, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      wallClockWindow: pulumi.decodeObjectInput(
        map['wallClockWindow'],
        MetricAlarmEvaluationWindowWallClockWindow.fromMap,
      ),
    );
  }
}
