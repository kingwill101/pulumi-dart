// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_threshold_config_response.dart';

/// The config for Prediction data drift detection.
class const GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigPredictionDriftDetectionConfigResponse({
  /// Key is the feature name and value is the threshold. The threshold here is against attribution score distance between different time windows.
  required final pulumi.Input<Map<String, String>>
  attributionScoreDriftThresholds,

  /// Drift anomaly detection threshold used by all features. When the per-feature thresholds are not set, this field can be used to specify a threshold for all features.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1ThresholdConfigResponse
  >
  defaultDriftThreshold,

  /// Key is the feature name and value is the threshold. If a feature needs to be monitored for drift, a value threshold must be configured for that feature. The threshold here is against feature distribution distance between different time windws.
  required final pulumi.Input<Map<String, String>> driftThresholds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributionScoreDriftThresholds': attributionScoreDriftThresholds,
      'defaultDriftThreshold':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1ThresholdConfigResponse,
            Map<String, dynamic>
          >(defaultDriftThreshold, (value) => value.toMap()),
      'driftThresholds': driftThresholds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributionScoreDriftThresholds: pulumi.decodeInput(
        map['attributionScoreDriftThresholds'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      defaultDriftThreshold: pulumi.decodeObjectInput(
        map['defaultDriftThreshold'],
        GoogleCloudAiplatformV1beta1ThresholdConfigResponse.fromMap,
      ),
      driftThresholds: pulumi.decodeInput(
        map['driftThresholds'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
