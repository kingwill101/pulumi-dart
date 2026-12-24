import 'package:pulumi/pulumi.dart' as pulumi;

/// The complexity of the password.
enum PasswordValidationPolicyComplexitySqladminV1beta4(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  complexityUnspecified("COMPLEXITY_UNSPECIFIED"),
  complexityDefault("COMPLEXITY_DEFAULT");

  static PasswordValidationPolicyComplexitySqladminV1beta4 fromValue(
    String value,
  ) => switch (value) {
    "COMPLEXITY_UNSPECIFIED" => .complexityUnspecified,
    "COMPLEXITY_DEFAULT" => .complexityDefault,
    _ => throw ArgumentError(
      'Unknown PasswordValidationPolicyComplexitySqladminV1beta4 value: $value',
    ),
  };
}
