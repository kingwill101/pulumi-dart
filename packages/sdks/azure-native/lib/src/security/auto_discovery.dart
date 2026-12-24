import 'package:pulumi/pulumi.dart' as pulumi;

/// AutoDiscovery states.
enum AutoDiscovery(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled"),
  valueNotApplicable("NotApplicable");

  static AutoDiscovery fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    "NotApplicable" => .valueNotApplicable,
    _ => throw ArgumentError('Unknown AutoDiscovery value: $value'),
  };
}
