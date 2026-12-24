import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets the business case savings option type.
enum SavingsOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  rI3Year("RI3Year"),
  savingsPlan3Year("SavingsPlan3Year");

  static SavingsOption fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "RI3Year" => .rI3Year,
    "SavingsPlan3Year" => .savingsPlan3Year,
    _ => throw ArgumentError('Unknown SavingsOption value: $value'),
  };
}
