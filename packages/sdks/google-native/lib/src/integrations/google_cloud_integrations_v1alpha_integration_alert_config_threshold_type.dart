import 'package:pulumi/pulumi.dart' as pulumi;

/// The threshold type, whether lower(expected_min) or upper(expected_max), for which this alert is being configured. If value falls below expected_min or exceeds expected_max, an alert will be fired.
enum GoogleCloudIntegrationsV1alphaIntegrationAlertConfigThresholdType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  thresholdTypeUnspecified("THRESHOLD_TYPE_UNSPECIFIED"),
  expectedMin("EXPECTED_MIN"),
  expectedMax("EXPECTED_MAX");

  static GoogleCloudIntegrationsV1alphaIntegrationAlertConfigThresholdType
  fromValue(String value) => switch (value) {
    "THRESHOLD_TYPE_UNSPECIFIED" => .thresholdTypeUnspecified,
    "EXPECTED_MIN" => .expectedMin,
    "EXPECTED_MAX" => .expectedMax,
    _ => throw ArgumentError(
      'Unknown GoogleCloudIntegrationsV1alphaIntegrationAlertConfigThresholdType value: $value',
    ),
  };
}
