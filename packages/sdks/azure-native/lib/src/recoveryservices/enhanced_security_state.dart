import 'package:pulumi/pulumi.dart' as pulumi;

enum EnhancedSecurityState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueEnabled("Enabled"),
  valueDisabled("Disabled"),
  valueAlwaysON("AlwaysON");

  static EnhancedSecurityState fromValue(String value) => switch (value) {
    "Invalid" => .valueInvalid,
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    "AlwaysON" => .valueAlwaysON,
    _ => throw ArgumentError('Unknown EnhancedSecurityState value: $value'),
  };
}
