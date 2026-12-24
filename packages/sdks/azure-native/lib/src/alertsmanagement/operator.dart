import 'package:pulumi/pulumi.dart' as pulumi;

/// Operator for a given condition.
enum Operator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  equals("Equals"),
  notEquals("NotEquals"),
  contains("Contains"),
  doesNotContain("DoesNotContain");

  static Operator fromValue(String value) => switch (value) {
    "Equals" => .equals,
    "NotEquals" => .notEquals,
    "Contains" => .contains,
    "DoesNotContain" => .doesNotContain,
    _ => throw ArgumentError('Unknown Operator value: $value'),
  };
}
