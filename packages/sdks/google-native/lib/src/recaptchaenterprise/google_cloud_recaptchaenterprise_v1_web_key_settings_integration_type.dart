import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Describes how this key is integrated with the website.
enum GoogleCloudRecaptchaenterpriseV1WebKeySettingsIntegrationType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  integrationTypeUnspecified("INTEGRATION_TYPE_UNSPECIFIED"),
  score("SCORE"),
  checkbox("CHECKBOX"),
  invisible("INVISIBLE");

  static GoogleCloudRecaptchaenterpriseV1WebKeySettingsIntegrationType
  fromValue(String value) => switch (value) {
    "INTEGRATION_TYPE_UNSPECIFIED" => .integrationTypeUnspecified,
    "SCORE" => .score,
    "CHECKBOX" => .checkbox,
    "INVISIBLE" => .invisible,
    _ => throw ArgumentError(
      'Unknown GoogleCloudRecaptchaenterpriseV1WebKeySettingsIntegrationType value: $value',
    ),
  };
}
