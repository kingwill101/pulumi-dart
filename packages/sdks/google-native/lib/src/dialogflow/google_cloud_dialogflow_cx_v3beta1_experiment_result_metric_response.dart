// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_experiment_result_confidence_interval_response.dart';

/// Metric and corresponding confidence intervals.
class const GoogleCloudDialogflowCxV3beta1ExperimentResultMetricResponse({
  /// The probability that the treatment is better than all other treatments in the experiment
  required final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1ExperimentResultConfidenceIntervalResponse
  >
  confidenceInterval,

  /// Count value of a metric.
  required final pulumi.Input<double> count,

  /// Count-based metric type. Only one of type or count_type is specified in each Metric.
  required final pulumi.Input<String> countType,

  /// Ratio value of a metric.
  required final pulumi.Input<double> ratio,

  /// Ratio-based metric type. Only one of type or count_type is specified in each Metric.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidenceInterval':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1ExperimentResultConfidenceIntervalResponse,
            Map<String, dynamic>
          >(confidenceInterval, (value) => value.toMap()),
      'count': count,
      'countType': countType,
      'ratio': ratio,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidenceInterval: pulumi.decodeObjectInput(
        map['confidenceInterval'],
        GoogleCloudDialogflowCxV3beta1ExperimentResultConfidenceIntervalResponse
            .fromMap,
      ),
      count: pulumi.decodeInput(map['count'], pulumi.decodeNumber),
      countType: pulumi.decodeInput(map['countType'], pulumi.decodeString),
      ratio: pulumi.decodeInput(map['ratio'], pulumi.decodeNumber),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
