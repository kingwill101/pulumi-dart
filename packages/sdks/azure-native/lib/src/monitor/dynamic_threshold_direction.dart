import 'package:pulumi/pulumi.dart' as pulumi;

/// Threshold direction
enum DynamicThresholdDirection(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  lowerThan("LowerThan"),
  greaterThan("GreaterThan"),
  greaterOrLowerThan("GreaterOrLowerThan");

  static DynamicThresholdDirection fromValue(String value) => switch (value) {
    "LowerThan" => .lowerThan,
    "GreaterThan" => .greaterThan,
    "GreaterOrLowerThan" => .greaterOrLowerThan,
    _ => throw ArgumentError('Unknown DynamicThresholdDirection value: $value'),
  };
}
