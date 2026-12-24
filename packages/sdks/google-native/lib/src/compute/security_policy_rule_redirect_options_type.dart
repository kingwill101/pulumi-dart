import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the redirect action.
enum SecurityPolicyRuleRedirectOptionsType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  external302("EXTERNAL_302"),
  googleRecaptcha("GOOGLE_RECAPTCHA");

  static SecurityPolicyRuleRedirectOptionsType fromValue(String value) =>
      switch (value) {
        "EXTERNAL_302" => .external302,
        "GOOGLE_RECAPTCHA" => .googleRecaptcha,
        _ => throw ArgumentError(
          'Unknown SecurityPolicyRuleRedirectOptionsType value: $value',
        ),
      };
}
