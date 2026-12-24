// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_elapsed_time_metric_policy_response.dart';

/// Pipeline Policy.
class const PipelinePolicyResponse({
  /// Pipeline ElapsedTime Metric Policy.
  final pulumi.Input<PipelineElapsedTimeMetricPolicyResponse?>?
  elapsedTimeMetric,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elapsedTimeMetric':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineElapsedTimeMetricPolicyResponse,
            Map<String, dynamic>
          >(elapsedTimeMetric, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elapsedTimeMetric: pulumi.decodeOptionalObjectInput(
        map['elapsedTimeMetric'],
        PipelineElapsedTimeMetricPolicyResponse.fromMap,
      ),
    );
  }
}
