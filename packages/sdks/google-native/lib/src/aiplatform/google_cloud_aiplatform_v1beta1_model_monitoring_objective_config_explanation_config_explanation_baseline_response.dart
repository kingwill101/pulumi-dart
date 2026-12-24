// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_big_query_destination_response.dart';
import 'google_cloud_aiplatform_v1beta1_gcs_destination_response.dart';

/// Output from BatchPredictionJob for Model Monitoring baseline dataset, which can be used to generate baseline attribution scores.
class const GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigExplanationConfigExplanationBaselineResponse({
  /// BigQuery location for BatchExplain output.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1BigQueryDestinationResponse
  >
  bigquery,

  /// Cloud Storage location for BatchExplain output.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1GcsDestinationResponse
  >
  gcs,

  /// The storage format of the predictions generated BatchPrediction job.
  required final pulumi.Input<String> predictionFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigquery':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1BigQueryDestinationResponse,
            Map<String, dynamic>
          >(bigquery, (value) => value.toMap()),
      'gcs':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1GcsDestinationResponse,
            Map<String, dynamic>
          >(gcs, (value) => value.toMap()),
      'predictionFormat': predictionFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigquery: pulumi.decodeObjectInput(
        map['bigquery'],
        GoogleCloudAiplatformV1beta1BigQueryDestinationResponse.fromMap,
      ),
      gcs: pulumi.decodeObjectInput(
        map['gcs'],
        GoogleCloudAiplatformV1beta1GcsDestinationResponse.fromMap,
      ),
      predictionFormat: pulumi.decodeInput(
        map['predictionFormat'],
        pulumi.decodeString,
      ),
    );
  }
}
