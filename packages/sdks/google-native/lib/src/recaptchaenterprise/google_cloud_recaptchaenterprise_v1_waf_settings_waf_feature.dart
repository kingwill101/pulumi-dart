import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The WAF feature for which this key is enabled.
enum GoogleCloudRecaptchaenterpriseV1WafSettingsWafFeature(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  wafFeatureUnspecified("WAF_FEATURE_UNSPECIFIED"),
  challengePage("CHALLENGE_PAGE"),
  sessionToken("SESSION_TOKEN"),
  actionToken("ACTION_TOKEN"),
  express("EXPRESS");

  static GoogleCloudRecaptchaenterpriseV1WafSettingsWafFeature fromValue(
    String value,
  ) => switch (value) {
    "WAF_FEATURE_UNSPECIFIED" => .wafFeatureUnspecified,
    "CHALLENGE_PAGE" => .challengePage,
    "SESSION_TOKEN" => .sessionToken,
    "ACTION_TOKEN" => .actionToken,
    "EXPRESS" => .express,
    _ => throw ArgumentError(
      'Unknown GoogleCloudRecaptchaenterpriseV1WafSettingsWafFeature value: $value',
    ),
  };
}
