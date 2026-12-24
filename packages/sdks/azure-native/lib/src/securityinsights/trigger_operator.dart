import 'package:pulumi/pulumi.dart' as pulumi;

/// The operation against the threshold that triggers alert rule.
enum TriggerOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGreaterThan("GreaterThan"),
  valueLessThan("LessThan"),
  valueEqual("Equal"),
  valueNotEqual("NotEqual");

  static TriggerOperator fromValue(String value) => switch (value) {
    "GreaterThan" => .valueGreaterThan,
    "LessThan" => .valueLessThan,
    "Equal" => .valueEqual,
    "NotEqual" => .valueNotEqual,
    _ => throw ArgumentError('Unknown TriggerOperator value: $value'),
  };
}
