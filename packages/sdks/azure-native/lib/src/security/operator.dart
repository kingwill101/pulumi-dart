import 'package:pulumi/pulumi.dart' as pulumi;

/// A valid comparer operator to use. A case-insensitive comparison will be applied for String PropertyType.
enum Operator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  equals("Equals"),
  greaterThan("GreaterThan"),
  greaterThanOrEqualTo("GreaterThanOrEqualTo"),
  lesserThan("LesserThan"),
  lesserThanOrEqualTo("LesserThanOrEqualTo"),
  notEquals("NotEquals"),
  contains("Contains"),
  startsWith("StartsWith"),
  endsWith("EndsWith");

  static Operator fromValue(String value) => switch (value) {
    "Equals" => .equals,
    "GreaterThan" => .greaterThan,
    "GreaterThanOrEqualTo" => .greaterThanOrEqualTo,
    "LesserThan" => .lesserThan,
    "LesserThanOrEqualTo" => .lesserThanOrEqualTo,
    "NotEquals" => .notEquals,
    "Contains" => .contains,
    "StartsWith" => .startsWith,
    "EndsWith" => .endsWith,
    _ => throw ArgumentError('Unknown Operator value: $value'),
  };
}
