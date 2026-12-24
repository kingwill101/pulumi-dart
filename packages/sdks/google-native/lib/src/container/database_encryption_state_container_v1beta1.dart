import 'package:pulumi/pulumi.dart' as pulumi;

/// The desired state of etcd encryption.
enum DatabaseEncryptionStateContainerV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("UNKNOWN"),
  encrypted("ENCRYPTED"),
  decrypted("DECRYPTED");

  static DatabaseEncryptionStateContainerV1beta1 fromValue(String value) =>
      switch (value) {
        "UNKNOWN" => .unknown,
        "ENCRYPTED" => .encrypted,
        "DECRYPTED" => .decrypted,
        _ => throw ArgumentError(
          'Unknown DatabaseEncryptionStateContainerV1beta1 value: $value',
        ),
      };
}
