// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_featurestore_monitoring_config_import_features_analysis_response.dart';
import 'google_cloud_aiplatform_v1beta1_featurestore_monitoring_config_snapshot_analysis_response.dart';
import 'google_cloud_aiplatform_v1beta1_featurestore_monitoring_config_threshold_config_response.dart';

/// Configuration of how features in Featurestore are monitored.
class const GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigResponse({
  /// Threshold for categorical features of anomaly detection. This is shared by all types of Featurestore Monitoring for categorical features (i.e. Features with type (Feature.ValueType) BOOL or STRING).
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigThresholdConfigResponse
  >
  categoricalThresholdConfig,

  /// The config for ImportFeatures Analysis Based Feature Monitoring.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigImportFeaturesAnalysisResponse
  >
  importFeaturesAnalysis,

  /// Threshold for numerical features of anomaly detection. This is shared by all objectives of Featurestore Monitoring for numerical features (i.e. Features with type (Feature.ValueType) DOUBLE or INT64).
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigThresholdConfigResponse
  >
  numericalThresholdConfig,

  /// The config for Snapshot Analysis Based Feature Monitoring.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigSnapshotAnalysisResponse
  >
  snapshotAnalysis,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categoricalThresholdConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigThresholdConfigResponse,
            Map<String, dynamic>
          >(categoricalThresholdConfig, (value) => value.toMap()),
      'importFeaturesAnalysis':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigImportFeaturesAnalysisResponse,
            Map<String, dynamic>
          >(importFeaturesAnalysis, (value) => value.toMap()),
      'numericalThresholdConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigThresholdConfigResponse,
            Map<String, dynamic>
          >(numericalThresholdConfig, (value) => value.toMap()),
      'snapshotAnalysis':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigSnapshotAnalysisResponse,
            Map<String, dynamic>
          >(snapshotAnalysis, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categoricalThresholdConfig: pulumi.decodeObjectInput(
        map['categoricalThresholdConfig'],
        GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigThresholdConfigResponse
            .fromMap,
      ),
      importFeaturesAnalysis: pulumi.decodeObjectInput(
        map['importFeaturesAnalysis'],
        GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigImportFeaturesAnalysisResponse
            .fromMap,
      ),
      numericalThresholdConfig: pulumi.decodeObjectInput(
        map['numericalThresholdConfig'],
        GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigThresholdConfigResponse
            .fromMap,
      ),
      snapshotAnalysis: pulumi.decodeObjectInput(
        map['snapshotAnalysis'],
        GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigSnapshotAnalysisResponse
            .fromMap,
      ),
    );
  }
}
