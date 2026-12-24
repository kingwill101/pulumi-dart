import 'package:pulumi/pulumi.dart' as pulumi;

/// Encryption state of the Backup Vault.
enum EncryptionState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled"),
  valueInconsistent("Inconsistent");

  static EncryptionState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    "Inconsistent" => .valueInconsistent,
    _ => throw ArgumentError('Unknown EncryptionState value: $value'),
  };
}
