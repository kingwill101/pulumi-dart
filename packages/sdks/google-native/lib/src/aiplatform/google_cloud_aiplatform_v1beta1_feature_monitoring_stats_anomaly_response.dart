// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_feature_stats_anomaly_response.dart';

/// A list of historical SnapshotAnalysis or ImportFeaturesAnalysis stats requested by user, sorted by FeatureStatsAnomaly.start_time descending.
class const GoogleCloudAiplatformV1beta1FeatureMonitoringStatsAnomalyResponse({
  /// The stats and anomalies generated at specific timestamp.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1FeatureStatsAnomalyResponse
  >
  featureStatsAnomaly,

  /// The objective for each stats.
  required final pulumi.Input<String> objective,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featureStatsAnomaly':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1FeatureStatsAnomalyResponse,
            Map<String, dynamic>
          >(featureStatsAnomaly, (value) => value.toMap()),
      'objective': objective,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      featureStatsAnomaly: pulumi.decodeObjectInput(
        map['featureStatsAnomaly'],
        GoogleCloudAiplatformV1beta1FeatureStatsAnomalyResponse.fromMap,
      ),
      objective: pulumi.decodeInput(map['objective'], pulumi.decodeString),
    );
  }
}
