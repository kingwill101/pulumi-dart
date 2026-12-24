import 'package:pulumi/pulumi.dart' as pulumi;

/// The current mode of the workspace manager configuration
enum Mode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static Mode fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown Mode value: $value'),
  };
}
