import 'package:pulumi/pulumi.dart' as pulumi;

/// describes if the policy is in enabled state or disabled state
enum PolicyEnabledState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static PolicyEnabledState fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown PolicyEnabledState value: $value'),
  };
}
