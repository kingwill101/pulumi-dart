import 'package:pulumi/pulumi.dart' as pulumi;

/// Should global admins be notified
enum NotifyGlobalAdmins(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static NotifyGlobalAdmins fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown NotifyGlobalAdmins value: $value'),
  };
}
