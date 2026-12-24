// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_experiment_result_version_metrics_response.dart';

/// The inference result which includes an objective metric to optimize and the confidence interval.
class const GoogleCloudDialogflowCxV3beta1ExperimentResultResponse({
  /// The last time the experiment's stats data was updated. Will have default value if stats have never been computed for this experiment.
  required final pulumi.Input<String> lastUpdateTime,

  /// Version variants and metrics.
  required final pulumi.Input<
    List<GoogleCloudDialogflowCxV3beta1ExperimentResultVersionMetricsResponse>
  >
  versionMetrics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastUpdateTime': lastUpdateTime,
      'versionMetrics':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudDialogflowCxV3beta1ExperimentResultVersionMetricsResponse
            >,
            List<Map<String, dynamic>>
          >(
            versionMetrics,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3beta1ExperimentResultVersionMetricsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastUpdateTime: pulumi.decodeInput(
        map['lastUpdateTime'],
        pulumi.decodeString,
      ),
      versionMetrics: pulumi.decodeInput(
        map['versionMetrics'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1ExperimentResultVersionMetricsResponse
              .fromMap,
        ),
      ),
    );
  }
}
