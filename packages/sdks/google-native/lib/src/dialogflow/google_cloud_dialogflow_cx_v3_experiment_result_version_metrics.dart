// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3_experiment_result_metric.dart';

/// Version variant and associated metrics.
class const GoogleCloudDialogflowCxV3ExperimentResultVersionMetrics({
  /// The metrics and corresponding confidence intervals in the inference result.
  final pulumi.Input<List<GoogleCloudDialogflowCxV3ExperimentResultMetric>?>?
  metrics,

  /// Number of sessions that were allocated to this version.
  final pulumi.Input<int?>? sessionCount,

  /// The name of the flow Version. Format: `projects//locations//agents//flows//versions/`.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDialogflowCxV3ExperimentResultMetric>,
            List<Map<String, dynamic>>
          >(
            metrics,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3ExperimentResultMetric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sessionCount': ?sessionCount,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metrics: pulumi.decodeOptionalInput(
        map['metrics'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3ExperimentResultMetric.fromMap,
        ),
      ),
      sessionCount: pulumi.decodeOptionalInput(
        map['sessionCount'],
        pulumi.decodeInt,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
