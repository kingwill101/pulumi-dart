// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Performance data class.
class const PerformanceDataResponse({
  /// Percentile of the utilization data values to be considered while assessing
  /// machines.
  final pulumi.Input<String?>? percentile,

  /// Gets or sets the end time to consider performance data for assessment.
  final pulumi.Input<String?>? perfDataEndTime,

  /// Gets or sets the start time to consider performance data for assessment.
  final pulumi.Input<String?>? perfDataStartTime,

  /// Time Range for which the historic utilization data should be considered for
  /// assessment.
  final pulumi.Input<String?>? timeRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percentile': ?percentile,
      'perfDataEndTime': ?perfDataEndTime,
      'perfDataStartTime': ?perfDataStartTime,
      'timeRange': ?timeRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percentile: pulumi.decodeOptionalInput(
        map['percentile'],
        pulumi.decodeString,
      ),
      perfDataEndTime: pulumi.decodeOptionalInput(
        map['perfDataEndTime'],
        pulumi.decodeString,
      ),
      perfDataStartTime: pulumi.decodeOptionalInput(
        map['perfDataStartTime'],
        pulumi.decodeString,
      ),
      timeRange: pulumi.decodeOptionalInput(
        map['timeRange'],
        pulumi.decodeString,
      ),
    );
  }
}
