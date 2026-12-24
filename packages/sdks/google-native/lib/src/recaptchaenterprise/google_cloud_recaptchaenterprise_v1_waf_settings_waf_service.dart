import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The WAF service that uses this key.
enum GoogleCloudRecaptchaenterpriseV1WafSettingsWafService(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  wafServiceUnspecified("WAF_SERVICE_UNSPECIFIED"),
  ca("CA"),
  fastly("FASTLY");

  static GoogleCloudRecaptchaenterpriseV1WafSettingsWafService fromValue(
    String value,
  ) => switch (value) {
    "WAF_SERVICE_UNSPECIFIED" => .wafServiceUnspecified,
    "CA" => .ca,
    "FASTLY" => .fastly,
    _ => throw ArgumentError(
      'Unknown GoogleCloudRecaptchaenterpriseV1WafSettingsWafService value: $value',
    ),
  };
}
