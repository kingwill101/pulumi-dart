// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_model_monitoring_objective_config_explanation_config_response.dart';
import 'google_cloud_aiplatform_v1beta1_model_monitoring_objective_config_prediction_drift_detection_config_response.dart';
import 'google_cloud_aiplatform_v1beta1_model_monitoring_objective_config_training_dataset_response.dart';
import 'google_cloud_aiplatform_v1beta1_model_monitoring_objective_config_training_prediction_skew_detection_config_response.dart';

/// The objective configuration for model monitoring, including the information needed to detect anomalies for one particular model.
class const GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigResponse({
  /// The config for integrating with Vertex Explainable AI.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigExplanationConfigResponse
  >
  explanationConfig,

  /// The config for drift of prediction data.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigPredictionDriftDetectionConfigResponse
  >
  predictionDriftDetectionConfig,

  /// Training dataset for models. This field has to be set only if TrainingPredictionSkewDetectionConfig is specified.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigTrainingDatasetResponse
  >
  trainingDataset,

  /// The config for skew between training data and prediction data.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigTrainingPredictionSkewDetectionConfigResponse
  >
  trainingPredictionSkewDetectionConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'explanationConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigExplanationConfigResponse,
            Map<String, dynamic>
          >(explanationConfig, (value) => value.toMap()),
      'predictionDriftDetectionConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigPredictionDriftDetectionConfigResponse,
            Map<String, dynamic>
          >(predictionDriftDetectionConfig, (value) => value.toMap()),
      'trainingDataset':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigTrainingDatasetResponse,
            Map<String, dynamic>
          >(trainingDataset, (value) => value.toMap()),
      'trainingPredictionSkewDetectionConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigTrainingPredictionSkewDetectionConfigResponse,
            Map<String, dynamic>
          >(trainingPredictionSkewDetectionConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      explanationConfig: pulumi.decodeObjectInput(
        map['explanationConfig'],
        GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigExplanationConfigResponse
            .fromMap,
      ),
      predictionDriftDetectionConfig: pulumi.decodeObjectInput(
        map['predictionDriftDetectionConfig'],
        GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigPredictionDriftDetectionConfigResponse
            .fromMap,
      ),
      trainingDataset: pulumi.decodeObjectInput(
        map['trainingDataset'],
        GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigTrainingDatasetResponse
            .fromMap,
      ),
      trainingPredictionSkewDetectionConfig: pulumi.decodeObjectInput(
        map['trainingPredictionSkewDetectionConfig'],
        GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigTrainingPredictionSkewDetectionConfigResponse
            .fromMap,
      ),
    );
  }
}
