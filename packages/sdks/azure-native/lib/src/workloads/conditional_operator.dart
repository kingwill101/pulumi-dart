import 'package:pulumi/pulumi.dart' as pulumi;

/// The threshold operator of the alert.
enum ConditionalOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  lessThan("LessThan"),
  greaterThan("GreaterThan"),
  equal("Equal"),
  greaterThanOrEqual("GreaterThanOrEqual"),
  lessThanOrEqual("LessThanOrEqual");

  static ConditionalOperator fromValue(String value) => switch (value) {
    "LessThan" => .lessThan,
    "GreaterThan" => .greaterThan,
    "Equal" => .equal,
    "GreaterThanOrEqual" => .greaterThanOrEqual,
    "LessThanOrEqual" => .lessThanOrEqual,
    _ => throw ArgumentError('Unknown ConditionalOperator value: $value'),
  };
}
