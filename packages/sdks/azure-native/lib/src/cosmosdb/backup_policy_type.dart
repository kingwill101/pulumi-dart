import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the mode of backups.
enum BackupPolicyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePeriodic("Periodic"),
  valueContinuous("Continuous");

  static BackupPolicyType fromValue(String value) => switch (value) {
    "Periodic" => .valuePeriodic,
    "Continuous" => .valueContinuous,
    _ => throw ArgumentError('Unknown BackupPolicyType value: $value'),
  };
}
