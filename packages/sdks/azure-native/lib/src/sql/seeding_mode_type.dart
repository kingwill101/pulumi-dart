import 'package:pulumi/pulumi.dart' as pulumi;

/// Database seeding mode – can be Automatic (default), or Manual for supported scenarios.
enum SeedingModeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAutomatic("Automatic"),
  valueManual("Manual");

  static SeedingModeType fromValue(String value) => switch (value) {
    "Automatic" => .valueAutomatic,
    "Manual" => .valueManual,
    _ => throw ArgumentError('Unknown SeedingModeType value: $value'),
  };
}
