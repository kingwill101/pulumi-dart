// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3_experiment_result_confidence_interval.dart';
import 'google_cloud_dialogflow_cx_v3_experiment_result_metric_count_type.dart';
import 'google_cloud_dialogflow_cx_v3_experiment_result_metric_type.dart';

/// Metric and corresponding confidence intervals.
class const GoogleCloudDialogflowCxV3ExperimentResultMetric({
  /// The probability that the treatment is better than all other treatments in the experiment
  final pulumi.Input<
    GoogleCloudDialogflowCxV3ExperimentResultConfidenceInterval?
  >?
  confidenceInterval,

  /// Count value of a metric.
  final pulumi.Input<double?>? count,

  /// Count-based metric type. Only one of type or count_type is specified in each Metric.
  final pulumi.Input<GoogleCloudDialogflowCxV3ExperimentResultMetricCountType?>?
  countType,

  /// Ratio value of a metric.
  final pulumi.Input<double?>? ratio,

  /// Ratio-based metric type. Only one of type or count_type is specified in each Metric.
  final pulumi.Input<GoogleCloudDialogflowCxV3ExperimentResultMetricType?>?
  type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidenceInterval':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3ExperimentResultConfidenceInterval,
            Map<String, dynamic>
          >(confidenceInterval, (value) => value.toMap()),
      'count': ?count,
      'countType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3ExperimentResultMetricCountType,
            String
          >(countType, (value) => value.wireValue),
      'ratio': ?ratio,
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3ExperimentResultMetricType,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidenceInterval: pulumi.decodeOptionalObjectInput(
        map['confidenceInterval'],
        GoogleCloudDialogflowCxV3ExperimentResultConfidenceInterval.fromMap,
      ),
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeNumber),
      countType: pulumi.decodeEnumOptionalInput(
        map['countType'],
        GoogleCloudDialogflowCxV3ExperimentResultMetricCountType.fromValue,
      ),
      ratio: pulumi.decodeOptionalInput(map['ratio'], pulumi.decodeNumber),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        GoogleCloudDialogflowCxV3ExperimentResultMetricType.fromValue,
      ),
    );
  }
}
