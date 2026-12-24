import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether or not the encryption is enabled for the workspace.
enum EncryptionStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static EncryptionStatus fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown EncryptionStatus value: $value'),
  };
}
