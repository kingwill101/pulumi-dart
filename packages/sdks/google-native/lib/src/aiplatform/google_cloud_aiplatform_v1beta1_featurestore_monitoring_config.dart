// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_featurestore_monitoring_config_import_features_analysis.dart';
import 'google_cloud_aiplatform_v1beta1_featurestore_monitoring_config_snapshot_analysis.dart';
import 'google_cloud_aiplatform_v1beta1_featurestore_monitoring_config_threshold_config.dart';

/// Configuration of how features in Featurestore are monitored.
class const GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfig({
  /// Threshold for categorical features of anomaly detection. This is shared by all types of Featurestore Monitoring for categorical features (i.e. Features with type (Feature.ValueType) BOOL or STRING).
  final pulumi.Input<
    GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigThresholdConfig?
  >?
  categoricalThresholdConfig,

  /// The config for ImportFeatures Analysis Based Feature Monitoring.
  final pulumi.Input<
    GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigImportFeaturesAnalysis?
  >?
  importFeaturesAnalysis,

  /// Threshold for numerical features of anomaly detection. This is shared by all objectives of Featurestore Monitoring for numerical features (i.e. Features with type (Feature.ValueType) DOUBLE or INT64).
  final pulumi.Input<
    GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigThresholdConfig?
  >?
  numericalThresholdConfig,

  /// The config for Snapshot Analysis Based Feature Monitoring.
  final pulumi.Input<
    GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigSnapshotAnalysis?
  >?
  snapshotAnalysis,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categoricalThresholdConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigThresholdConfig,
            Map<String, dynamic>
          >(categoricalThresholdConfig, (value) => value.toMap()),
      'importFeaturesAnalysis':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigImportFeaturesAnalysis,
            Map<String, dynamic>
          >(importFeaturesAnalysis, (value) => value.toMap()),
      'numericalThresholdConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigThresholdConfig,
            Map<String, dynamic>
          >(numericalThresholdConfig, (value) => value.toMap()),
      'snapshotAnalysis':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigSnapshotAnalysis,
            Map<String, dynamic>
          >(snapshotAnalysis, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categoricalThresholdConfig: pulumi.decodeOptionalObjectInput(
        map['categoricalThresholdConfig'],
        GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigThresholdConfig
            .fromMap,
      ),
      importFeaturesAnalysis: pulumi.decodeOptionalObjectInput(
        map['importFeaturesAnalysis'],
        GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigImportFeaturesAnalysis
            .fromMap,
      ),
      numericalThresholdConfig: pulumi.decodeOptionalObjectInput(
        map['numericalThresholdConfig'],
        GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigThresholdConfig
            .fromMap,
      ),
      snapshotAnalysis: pulumi.decodeOptionalObjectInput(
        map['snapshotAnalysis'],
        GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigSnapshotAnalysis
            .fromMap,
      ),
    );
  }
}
