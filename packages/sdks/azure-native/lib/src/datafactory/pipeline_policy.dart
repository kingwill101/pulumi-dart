// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_elapsed_time_metric_policy.dart';

/// Pipeline Policy.
class const PipelinePolicy({
  /// Pipeline ElapsedTime Metric Policy.
  final pulumi.Input<PipelineElapsedTimeMetricPolicy?>? elapsedTimeMetric,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elapsedTimeMetric':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineElapsedTimeMetricPolicy,
            Map<String, dynamic>
          >(elapsedTimeMetric, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elapsedTimeMetric: pulumi.decodeOptionalObjectInput(
        map['elapsedTimeMetric'],
        PipelineElapsedTimeMetricPolicy.fromMap,
      ),
    );
  }
}
