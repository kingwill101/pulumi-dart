import 'package:pulumi/pulumi.dart' as pulumi;

/// The action taken if the reCAPTCHA score of a request is within the interval [start_score, end_score].
enum GoogleCloudIdentitytoolkitAdminV2RecaptchaManagedRuleAction(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  recaptchaActionUnspecified("RECAPTCHA_ACTION_UNSPECIFIED"),
  block("BLOCK");

  static GoogleCloudIdentitytoolkitAdminV2RecaptchaManagedRuleAction fromValue(
    String value,
  ) => switch (value) {
    "RECAPTCHA_ACTION_UNSPECIFIED" => .recaptchaActionUnspecified,
    "BLOCK" => .block,
    _ => throw ArgumentError(
      'Unknown GoogleCloudIdentitytoolkitAdminV2RecaptchaManagedRuleAction value: $value',
    ),
  };
}
