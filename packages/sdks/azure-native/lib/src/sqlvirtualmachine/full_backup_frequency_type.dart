import 'package:pulumi/pulumi.dart' as pulumi;

/// Frequency of full backups. In both cases, full backups begin during the next scheduled time window.
enum FullBackupFrequencyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  daily("Daily"),
  weekly("Weekly");

  static FullBackupFrequencyType fromValue(String value) => switch (value) {
    "Daily" => .daily,
    "Weekly" => .weekly,
    _ => throw ArgumentError('Unknown FullBackupFrequencyType value: $value'),
  };
}
