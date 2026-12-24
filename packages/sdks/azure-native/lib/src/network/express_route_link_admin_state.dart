import 'package:pulumi/pulumi.dart' as pulumi;

/// Administrative state of the physical port.
enum ExpressRouteLinkAdminState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static ExpressRouteLinkAdminState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError(
      'Unknown ExpressRouteLinkAdminState value: $value',
    ),
  };
}
