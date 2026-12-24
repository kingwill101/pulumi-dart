import 'package:pulumi/pulumi.dart' as pulumi;

/// Enables encryption for in-flight smb3 data. Only applicable for SMB/DualProtocol cache.
enum SmbEncryptionState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static SmbEncryptionState fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown SmbEncryptionState value: $value'),
  };
}
