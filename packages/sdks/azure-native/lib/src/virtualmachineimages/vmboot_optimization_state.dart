import 'package:pulumi/pulumi.dart' as pulumi;

/// Enabling this field will improve VM boot time by optimizing the final customized image output.
enum VMBootOptimizationState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static VMBootOptimizationState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown VMBootOptimizationState value: $value'),
  };
}
