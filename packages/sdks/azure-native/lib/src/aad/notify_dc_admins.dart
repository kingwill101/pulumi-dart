import 'package:pulumi/pulumi.dart' as pulumi;

/// Should domain controller admins be notified
enum NotifyDcAdmins(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static NotifyDcAdmins fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown NotifyDcAdmins value: $value'),
  };
}
