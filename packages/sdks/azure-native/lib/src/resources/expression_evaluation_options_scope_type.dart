import 'package:pulumi/pulumi.dart' as pulumi;

/// The scope to be used for evaluation of parameters, variables and functions in a nested template.
enum ExpressionEvaluationOptionsScopeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueOuter("Outer"),
  valueInner("Inner");

  static ExpressionEvaluationOptionsScopeType fromValue(String value) =>
      switch (value) {
        "NotSpecified" => .valueNotSpecified,
        "Outer" => .valueOuter,
        "Inner" => .valueInner,
        _ => throw ArgumentError(
          'Unknown ExpressionEvaluationOptionsScopeType value: $value',
        ),
      };
}
