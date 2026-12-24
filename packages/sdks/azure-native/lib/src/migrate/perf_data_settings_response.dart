// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Data model of Performance Data Settings.
class const PerfDataSettingsResponse({
  /// Gets percentile utilization for performance data.
  required final pulumi.Input<String> percentile,

  /// Gets or sets perf data end time.
  final pulumi.Input<String?>? perfDataEndTime,

  /// Gets or sets perf data start time.
  final pulumi.Input<String?>? perfDataStartTime,

  /// Gets perf data time range.
  required final pulumi.Input<String> timeRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percentile': percentile,
      'perfDataEndTime': ?perfDataEndTime,
      'perfDataStartTime': ?perfDataStartTime,
      'timeRange': timeRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percentile: pulumi.decodeInput(map['percentile'], pulumi.decodeString),
      perfDataEndTime: pulumi.decodeOptionalInput(
        map['perfDataEndTime'],
        pulumi.decodeString,
      ),
      perfDataStartTime: pulumi.decodeOptionalInput(
        map['perfDataStartTime'],
        pulumi.decodeString,
      ),
      timeRange: pulumi.decodeInput(map['timeRange'], pulumi.decodeString),
    );
  }
}
