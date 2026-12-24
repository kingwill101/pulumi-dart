// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_threshold_config.dart';

/// The config for Training & Prediction data skew detection. It specifies the training dataset sources and the skew detection parameters.
class const GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigTrainingPredictionSkewDetectionConfig({
  /// Key is the feature name and value is the threshold. The threshold here is against attribution score distance between the training and prediction feature.
  final pulumi.Input<Map<String, String>?>? attributionScoreSkewThresholds,

  /// Skew anomaly detection threshold used by all features. When the per-feature thresholds are not set, this field can be used to specify a threshold for all features.
  final pulumi.Input<GoogleCloudAiplatformV1beta1ThresholdConfig?>?
  defaultSkewThreshold,

  /// Key is the feature name and value is the threshold. If a feature needs to be monitored for skew, a value threshold must be configured for that feature. The threshold here is against feature distribution distance between the training and prediction feature.
  final pulumi.Input<Map<String, String>?>? skewThresholds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributionScoreSkewThresholds': ?attributionScoreSkewThresholds,
      'defaultSkewThreshold':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1ThresholdConfig,
            Map<String, dynamic>
          >(defaultSkewThreshold, (value) => value.toMap()),
      'skewThresholds': ?skewThresholds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributionScoreSkewThresholds: pulumi.decodeOptionalInput(
        map['attributionScoreSkewThresholds'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      defaultSkewThreshold: pulumi.decodeOptionalObjectInput(
        map['defaultSkewThreshold'],
        GoogleCloudAiplatformV1beta1ThresholdConfig.fromMap,
      ),
      skewThresholds: pulumi.decodeOptionalInput(
        map['skewThresholds'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
