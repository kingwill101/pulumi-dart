import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the type of vault.
enum ReplicationVaultType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisasterRecovery("DisasterRecovery"),
  valueMigrate("Migrate");

  static ReplicationVaultType fromValue(String value) => switch (value) {
    "DisasterRecovery" => .valueDisasterRecovery,
    "Migrate" => .valueMigrate,
    _ => throw ArgumentError('Unknown ReplicationVaultType value: $value'),
  };
}
