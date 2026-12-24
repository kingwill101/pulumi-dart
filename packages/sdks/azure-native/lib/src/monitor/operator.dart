import 'package:pulumi/pulumi.dart' as pulumi;

/// the criteria operator.
enum Operator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEquals("Equals"),
  valueGreaterThan("GreaterThan"),
  valueGreaterThanOrEqual("GreaterThanOrEqual"),
  valueLessThan("LessThan"),
  valueLessThanOrEqual("LessThanOrEqual");

  static Operator fromValue(String value) => switch (value) {
    "Equals" => .valueEquals,
    "GreaterThan" => .valueGreaterThan,
    "GreaterThanOrEqual" => .valueGreaterThanOrEqual,
    "LessThan" => .valueLessThan,
    "LessThanOrEqual" => .valueLessThanOrEqual,
    _ => throw ArgumentError('Unknown Operator value: $value'),
  };
}
