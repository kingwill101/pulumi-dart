import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of key pair. Note that ED25519 keys are not supported for Windows instances. If the ``PublicKeyMaterial`` property is specified, the ``KeyType`` property is ignored, and the key type is inferred from the ``PublicKeyMaterial`` value. Default: ``rsa``
enum KeyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ed25519("ed25519"),
  rsa("rsa");

  static KeyType fromValue(String value) => switch (value) {
    "ed25519" => .ed25519,
    "rsa" => .rsa,
    _ => throw ArgumentError('Unknown KeyType value: $value'),
  };
}
