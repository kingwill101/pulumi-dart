// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_experiment_result_metric_response.dart';

/// Version variant and associated metrics.
class const GoogleCloudDialogflowCxV3beta1ExperimentResultVersionMetricsResponse({
  /// The metrics and corresponding confidence intervals in the inference result.
  required final pulumi.Input<
    List<GoogleCloudDialogflowCxV3beta1ExperimentResultMetricResponse>
  >
  metrics,

  /// Number of sessions that were allocated to this version.
  required final pulumi.Input<int> sessionCount,

  /// The name of the flow Version. Format: `projects//locations//agents//flows//versions/`.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metrics':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowCxV3beta1ExperimentResultMetricResponse>,
            List<Map<String, dynamic>>
          >(
            metrics,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3beta1ExperimentResultMetricResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sessionCount': sessionCount,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metrics: pulumi.decodeInput(
        map['metrics'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1ExperimentResultMetricResponse.fromMap,
        ),
      ),
      sessionCount: pulumi.decodeInput(map['sessionCount'], pulumi.decodeInt),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
