import 'package:pulumi/pulumi.dart' as pulumi;

/// Hybrid secondary usage. Possible values are 'Active' (default value) and 'Passive' (customer uses the secondary as Passive DR).
enum HybridSecondaryUsage(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueActive("Active"),
  valuePassive("Passive");

  static HybridSecondaryUsage fromValue(String value) => switch (value) {
    "Active" => .valueActive,
    "Passive" => .valuePassive,
    _ => throw ArgumentError('Unknown HybridSecondaryUsage value: $value'),
  };
}
