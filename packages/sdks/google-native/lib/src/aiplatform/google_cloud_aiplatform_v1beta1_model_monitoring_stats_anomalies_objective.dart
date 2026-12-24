import 'package:pulumi/pulumi.dart' as pulumi;

/// Model Monitoring Objective those stats and anomalies belonging to.
enum GoogleCloudAiplatformV1beta1ModelMonitoringStatsAnomaliesObjective(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  modelDeploymentMonitoringObjectiveTypeUnspecified(
    "MODEL_DEPLOYMENT_MONITORING_OBJECTIVE_TYPE_UNSPECIFIED",
  ),
  rawFeatureSkew("RAW_FEATURE_SKEW"),
  rawFeatureDrift("RAW_FEATURE_DRIFT"),
  featureAttributionSkew("FEATURE_ATTRIBUTION_SKEW"),
  featureAttributionDrift("FEATURE_ATTRIBUTION_DRIFT");

  static GoogleCloudAiplatformV1beta1ModelMonitoringStatsAnomaliesObjective
  fromValue(String value) => switch (value) {
    "MODEL_DEPLOYMENT_MONITORING_OBJECTIVE_TYPE_UNSPECIFIED" =>
      .modelDeploymentMonitoringObjectiveTypeUnspecified,
    "RAW_FEATURE_SKEW" => .rawFeatureSkew,
    "RAW_FEATURE_DRIFT" => .rawFeatureDrift,
    "FEATURE_ATTRIBUTION_SKEW" => .featureAttributionSkew,
    "FEATURE_ATTRIBUTION_DRIFT" => .featureAttributionDrift,
    _ => throw ArgumentError(
      'Unknown GoogleCloudAiplatformV1beta1ModelMonitoringStatsAnomaliesObjective value: $value',
    ),
  };
}
