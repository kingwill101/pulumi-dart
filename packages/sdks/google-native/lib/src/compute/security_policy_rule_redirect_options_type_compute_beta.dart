import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the redirect action.
enum SecurityPolicyRuleRedirectOptionsTypeComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  external302("EXTERNAL_302"),
  googleRecaptcha("GOOGLE_RECAPTCHA");

  static SecurityPolicyRuleRedirectOptionsTypeComputeBeta fromValue(
    String value,
  ) => switch (value) {
    "EXTERNAL_302" => .external302,
    "GOOGLE_RECAPTCHA" => .googleRecaptcha,
    _ => throw ArgumentError(
      'Unknown SecurityPolicyRuleRedirectOptionsTypeComputeBeta value: $value',
    ),
  };
}
