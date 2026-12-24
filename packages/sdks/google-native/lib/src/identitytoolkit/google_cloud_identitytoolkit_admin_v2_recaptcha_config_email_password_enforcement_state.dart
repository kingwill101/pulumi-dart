import 'package:pulumi/pulumi.dart' as pulumi;

/// The reCAPTCHA config for email/password provider, containing the enforcement status. The email/password provider contains all related user flows protected by reCAPTCHA.
enum GoogleCloudIdentitytoolkitAdminV2RecaptchaConfigEmailPasswordEnforcementState(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  recaptchaProviderEnforcementStateUnspecified(
    "RECAPTCHA_PROVIDER_ENFORCEMENT_STATE_UNSPECIFIED",
  ),
  off("OFF"),
  audit("AUDIT"),
  enforce("ENFORCE");

  static GoogleCloudIdentitytoolkitAdminV2RecaptchaConfigEmailPasswordEnforcementState
  fromValue(String value) => switch (value) {
    "RECAPTCHA_PROVIDER_ENFORCEMENT_STATE_UNSPECIFIED" =>
      .recaptchaProviderEnforcementStateUnspecified,
    "OFF" => .off,
    "AUDIT" => .audit,
    "ENFORCE" => .enforce,
    _ => throw ArgumentError(
      'Unknown GoogleCloudIdentitytoolkitAdminV2RecaptchaConfigEmailPasswordEnforcementState value: $value',
    ),
  };
}
