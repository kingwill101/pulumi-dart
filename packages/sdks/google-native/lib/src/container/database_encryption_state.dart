import 'package:pulumi/pulumi.dart' as pulumi;

/// The desired state of etcd encryption.
enum DatabaseEncryptionState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("UNKNOWN"),
  encrypted("ENCRYPTED"),
  decrypted("DECRYPTED");

  static DatabaseEncryptionState fromValue(String value) => switch (value) {
    "UNKNOWN" => .unknown,
    "ENCRYPTED" => .encrypted,
    "DECRYPTED" => .decrypted,
    _ => throw ArgumentError('Unknown DatabaseEncryptionState value: $value'),
  };
}
