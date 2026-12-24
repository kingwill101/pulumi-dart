import 'package:pulumi/pulumi.dart' as pulumi;

enum SoftDeleteState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueEnabled("Enabled"),
  valueDisabled("Disabled"),
  valueAlwaysON("AlwaysON");

  static SoftDeleteState fromValue(String value) => switch (value) {
    "Invalid" => .valueInvalid,
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    "AlwaysON" => .valueAlwaysON,
    _ => throw ArgumentError('Unknown SoftDeleteState value: $value'),
  };
}
