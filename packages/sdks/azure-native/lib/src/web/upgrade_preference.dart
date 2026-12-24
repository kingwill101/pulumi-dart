import 'package:pulumi/pulumi.dart' as pulumi;

/// Upgrade Preference
enum UpgradePreference(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  early("Early"),
  late("Late"),
  manual("Manual");

  static UpgradePreference fromValue(String value) => switch (value) {
    "None" => .none,
    "Early" => .early,
    "Late" => .late,
    "Manual" => .manual,
    _ => throw ArgumentError('Unknown UpgradePreference value: $value'),
  };
}
