import 'package:pulumi/pulumi.dart' as pulumi;

/// Operator how to compare the signal value with the threshold
enum SignalOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  lessThan("LessThan"),
  lessThanOrEqual("LessThanOrEqual"),
  greaterThan("GreaterThan"),
  greaterThanOrEqual("GreaterThanOrEqual"),
  equal("Equal");

  static SignalOperator fromValue(String value) => switch (value) {
    "LessThan" => .lessThan,
    "LessThanOrEqual" => .lessThanOrEqual,
    "GreaterThan" => .greaterThan,
    "GreaterThanOrEqual" => .greaterThanOrEqual,
    "Equal" => .equal,
    _ => throw ArgumentError('Unknown SignalOperator value: $value'),
  };
}
