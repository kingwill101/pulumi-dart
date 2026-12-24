import 'package:pulumi/pulumi.dart' as pulumi;

/// The algorithm used to encrypt "Value".
enum EncryptionAlgorithm(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueAES256("AES256"),
  valueRSAESPKCS1V15("RSAES_PKCS1_v_1_5");

  static EncryptionAlgorithm fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "AES256" => .valueAES256,
    "RSAES_PKCS1_v_1_5" => .valueRSAESPKCS1V15,
    _ => throw ArgumentError('Unknown EncryptionAlgorithm value: $value'),
  };
}
