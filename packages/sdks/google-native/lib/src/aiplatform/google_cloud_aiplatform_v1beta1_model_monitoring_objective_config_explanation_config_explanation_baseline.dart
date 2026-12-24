// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_big_query_destination.dart';
import 'google_cloud_aiplatform_v1beta1_gcs_destination.dart';
import 'google_cloud_aiplatform_v1beta1_model_monitoring_objective_config_explanation_config_explanation_baseline_prediction_format.dart';

/// Output from BatchPredictionJob for Model Monitoring baseline dataset, which can be used to generate baseline attribution scores.
class const GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigExplanationConfigExplanationBaseline({
  /// BigQuery location for BatchExplain output.
  final pulumi.Input<GoogleCloudAiplatformV1beta1BigQueryDestination?>?
  bigquery,

  /// Cloud Storage location for BatchExplain output.
  final pulumi.Input<GoogleCloudAiplatformV1beta1GcsDestination?>? gcs,

  /// The storage format of the predictions generated BatchPrediction job.
  final pulumi.Input<
    GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigExplanationConfigExplanationBaselinePredictionFormat?
  >?
  predictionFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigquery':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1BigQueryDestination,
            Map<String, dynamic>
          >(bigquery, (value) => value.toMap()),
      'gcs':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1GcsDestination,
            Map<String, dynamic>
          >(gcs, (value) => value.toMap()),
      'predictionFormat':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigExplanationConfigExplanationBaselinePredictionFormat,
            String
          >(predictionFormat, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigquery: pulumi.decodeOptionalObjectInput(
        map['bigquery'],
        GoogleCloudAiplatformV1beta1BigQueryDestination.fromMap,
      ),
      gcs: pulumi.decodeOptionalObjectInput(
        map['gcs'],
        GoogleCloudAiplatformV1beta1GcsDestination.fromMap,
      ),
      predictionFormat: pulumi.decodeEnumOptionalInput(
        map['predictionFormat'],
        GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigExplanationConfigExplanationBaselinePredictionFormat
            .fromValue,
      ),
    );
  }
}
