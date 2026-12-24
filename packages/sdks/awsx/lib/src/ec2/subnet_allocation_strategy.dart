import 'package:pulumi/pulumi.dart' as pulumi;

/// Strategy for calculating subnet ranges from the subnet specifications.
enum SubnetAllocationStrategy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLegacy("Legacy"),
  valueAuto("Auto"),
  valueAutoMerge("AutoMerge"),
  valueExact("Exact");

  static SubnetAllocationStrategy fromValue(String value) => switch (value) {
    "Legacy" => .valueLegacy,
    "Auto" => .valueAuto,
    "AutoMerge" => .valueAutoMerge,
    "Exact" => .valueExact,
    _ => throw ArgumentError('Unknown SubnetAllocationStrategy value: $value'),
  };
}
