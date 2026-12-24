import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether notifications should be skipped.
enum SkipNotifications(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unspecified("Unspecified"),
  enabled("Enabled"),
  disabled("Disabled");

  static SkipNotifications fromValue(String value) => switch (value) {
    "Unspecified" => .unspecified,
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown SkipNotifications value: $value'),
  };
}
