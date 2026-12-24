import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Settings for the frequency and difficulty at which this key triggers captcha challenges. This should only be specified for IntegrationTypes CHECKBOX and INVISIBLE.
enum GoogleCloudRecaptchaenterpriseV1WebKeySettingsChallengeSecurityPreference(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  challengeSecurityPreferenceUnspecified(
    "CHALLENGE_SECURITY_PREFERENCE_UNSPECIFIED",
  ),
  usability("USABILITY"),
  balance("BALANCE"),
  security("SECURITY");

  static GoogleCloudRecaptchaenterpriseV1WebKeySettingsChallengeSecurityPreference
  fromValue(String value) => switch (value) {
    "CHALLENGE_SECURITY_PREFERENCE_UNSPECIFIED" =>
      .challengeSecurityPreferenceUnspecified,
    "USABILITY" => .usability,
    "BALANCE" => .balance,
    "SECURITY" => .security,
    _ => throw ArgumentError(
      'Unknown GoogleCloudRecaptchaenterpriseV1WebKeySettingsChallengeSecurityPreference value: $value',
    ),
  };
}
