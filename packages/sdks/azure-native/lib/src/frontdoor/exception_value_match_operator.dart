import 'package:pulumi/pulumi.dart' as pulumi;

/// Comparison operator to apply to the value to be matched.
enum ExceptionValueMatchOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  equals("Equals"),
  contains("Contains"),
  startsWith("StartsWith"),
  endsWith("EndsWith"),
  equalsAny("EqualsAny"),
  iPMatch("IPMatch");

  static ExceptionValueMatchOperator fromValue(String value) => switch (value) {
    "Equals" => .equals,
    "Contains" => .contains,
    "StartsWith" => .startsWith,
    "EndsWith" => .endsWith,
    "EqualsAny" => .equalsAny,
    "IPMatch" => .iPMatch,
    _ => throw ArgumentError(
      'Unknown ExceptionValueMatchOperator value: $value',
    ),
  };
}
