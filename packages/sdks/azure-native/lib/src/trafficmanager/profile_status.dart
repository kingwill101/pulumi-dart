import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of the Traffic Manager profile.
enum ProfileStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static ProfileStatus fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown ProfileStatus value: $value'),
  };
}
