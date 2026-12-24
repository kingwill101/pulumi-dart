// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_gcs_destination_response.dart';
import 'google_cloud_aiplatform_v1beta1_model_monitoring_alert_config_response.dart';
import 'google_cloud_aiplatform_v1beta1_model_monitoring_objective_config_response.dart';

/// The model monitoring configuration used for Batch Prediction Job.
class const GoogleCloudAiplatformV1beta1ModelMonitoringConfigResponse({
  /// Model monitoring alert config.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1ModelMonitoringAlertConfigResponse
  >
  alertConfig,

  /// YAML schema file uri in Cloud Storage describing the format of a single instance that you want Tensorflow Data Validation (TFDV) to analyze. If there are any data type differences between predict instance and TFDV instance, this field can be used to override the schema. For models trained with Vertex AI, this field must be set as all the fields in predict instance formatted as string.
  required final pulumi.Input<String> analysisInstanceSchemaUri,

  /// Model monitoring objective config.
  required final pulumi.Input<
    List<GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigResponse>
  >
  objectiveConfigs,

  /// A Google Cloud Storage location for batch prediction model monitoring to dump statistics and anomalies. If not provided, a folder will be created in customer project to hold statistics and anomalies.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1GcsDestinationResponse
  >
  statsAnomaliesBaseDirectory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1ModelMonitoringAlertConfigResponse,
            Map<String, dynamic>
          >(alertConfig, (value) => value.toMap()),
      'analysisInstanceSchemaUri': analysisInstanceSchemaUri,
      'objectiveConfigs':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigResponse
            >,
            List<Map<String, dynamic>>
          >(
            objectiveConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statsAnomaliesBaseDirectory':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1GcsDestinationResponse,
            Map<String, dynamic>
          >(statsAnomaliesBaseDirectory, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertConfig: pulumi.decodeObjectInput(
        map['alertConfig'],
        GoogleCloudAiplatformV1beta1ModelMonitoringAlertConfigResponse.fromMap,
      ),
      analysisInstanceSchemaUri: pulumi.decodeInput(
        map['analysisInstanceSchemaUri'],
        pulumi.decodeString,
      ),
      objectiveConfigs: pulumi.decodeInput(
        map['objectiveConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigResponse
              .fromMap,
        ),
      ),
      statsAnomaliesBaseDirectory: pulumi.decodeObjectInput(
        map['statsAnomaliesBaseDirectory'],
        GoogleCloudAiplatformV1beta1GcsDestinationResponse.fromMap,
      ),
    );
  }
}
