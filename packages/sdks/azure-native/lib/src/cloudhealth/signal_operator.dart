import 'package:pulumi/pulumi.dart' as pulumi;

/// Operator how to compare the signal value with the threshold
enum SignalOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  lowerThan("LowerThan"),
  lowerOrEquals("LowerOrEquals"),
  greaterThan("GreaterThan"),
  greaterOrEquals("GreaterOrEquals"),
  equals("Equals");

  static SignalOperator fromValue(String value) => switch (value) {
    "LowerThan" => .lowerThan,
    "LowerOrEquals" => .lowerOrEquals,
    "GreaterThan" => .greaterThan,
    "GreaterOrEquals" => .greaterOrEquals,
    "Equals" => .equals,
    _ => throw ArgumentError('Unknown SignalOperator value: $value'),
  };
}
