import 'package:pulumi/pulumi.dart' as pulumi;

/// The operator used to compare the metric value against the threshold.
enum DynamicThresholdOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGreaterThan("GreaterThan"),
  valueLessThan("LessThan"),
  valueGreaterOrLessThan("GreaterOrLessThan");

  static DynamicThresholdOperator fromValue(String value) => switch (value) {
    "GreaterThan" => .valueGreaterThan,
    "LessThan" => .valueLessThan,
    "GreaterOrLessThan" => .valueGreaterOrLessThan,
    _ => throw ArgumentError('Unknown DynamicThresholdOperator value: $value'),
  };
}
