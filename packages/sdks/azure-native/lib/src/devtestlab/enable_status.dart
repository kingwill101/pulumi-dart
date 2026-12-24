import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of the schedule (i.e. Enabled, Disabled)
enum EnableStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static EnableStatus fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown EnableStatus value: $value'),
  };
}
