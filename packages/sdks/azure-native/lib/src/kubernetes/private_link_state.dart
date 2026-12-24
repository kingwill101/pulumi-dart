import 'package:pulumi/pulumi.dart' as pulumi;

/// Property which describes the state of private link on a connected cluster resource.
enum PrivateLinkState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static PrivateLinkState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown PrivateLinkState value: $value'),
  };
}
