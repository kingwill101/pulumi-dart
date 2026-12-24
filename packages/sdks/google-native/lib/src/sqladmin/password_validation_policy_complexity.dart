import 'package:pulumi/pulumi.dart' as pulumi;

/// The complexity of the password.
enum PasswordValidationPolicyComplexity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  complexityUnspecified("COMPLEXITY_UNSPECIFIED"),
  complexityDefault("COMPLEXITY_DEFAULT");

  static PasswordValidationPolicyComplexity fromValue(String value) =>
      switch (value) {
        "COMPLEXITY_UNSPECIFIED" => .complexityUnspecified,
        "COMPLEXITY_DEFAULT" => .complexityDefault,
        _ => throw ArgumentError(
          'Unknown PasswordValidationPolicyComplexity value: $value',
        ),
      };
}
