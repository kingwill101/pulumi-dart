import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether to enable / disable / inherite default hebavior for import features analysis.
enum GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigImportFeaturesAnalysisState(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  default_("DEFAULT"),
  enabled("ENABLED"),
  disabled("DISABLED");

  static GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigImportFeaturesAnalysisState
  fromValue(String value) => switch (value) {
    "STATE_UNSPECIFIED" => .stateUnspecified,
    "DEFAULT" => .default_,
    "ENABLED" => .enabled,
    "DISABLED" => .disabled,
    _ => throw ArgumentError(
      'Unknown GoogleCloudAiplatformV1beta1FeaturestoreMonitoringConfigImportFeaturesAnalysisState value: $value',
    ),
  };
}
