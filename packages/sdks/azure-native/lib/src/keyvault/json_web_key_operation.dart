import 'package:pulumi/pulumi.dart' as pulumi;

/// The permitted JSON web key operations of the key. For more information, see JsonWebKeyOperation.
enum JsonWebKeyOperation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  encrypt("encrypt"),
  decrypt("decrypt"),
  sign("sign"),
  verify("verify"),
  wrapKey("wrapKey"),
  unwrapKey("unwrapKey"),
  import("import"),
  release("release");

  static JsonWebKeyOperation fromValue(String value) => switch (value) {
    "encrypt" => .encrypt,
    "decrypt" => .decrypt,
    "sign" => .sign,
    "verify" => .verify,
    "wrapKey" => .wrapKey,
    "unwrapKey" => .unwrapKey,
    "import" => .import,
    "release" => .release,
    _ => throw ArgumentError('Unknown JsonWebKeyOperation value: $value'),
  };
}
