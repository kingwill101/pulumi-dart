import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutability state
enum ImmutabilityState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueUnlocked("Unlocked"),
  valueLocked("Locked");

  static ImmutabilityState fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Unlocked" => .valueUnlocked,
    "Locked" => .valueLocked,
    _ => throw ArgumentError('Unknown ImmutabilityState value: $value'),
  };
}
