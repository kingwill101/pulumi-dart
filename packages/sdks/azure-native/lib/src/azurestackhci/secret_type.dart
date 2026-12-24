import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the secret used for authentication.
enum SecretType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  keyVault("KeyVault"),
  sshPubKey("SshPubKey");

  static SecretType fromValue(String value) => switch (value) {
    "KeyVault" => .keyVault,
    "SshPubKey" => .sshPubKey,
    _ => throw ArgumentError('Unknown SecretType value: $value'),
  };
}
