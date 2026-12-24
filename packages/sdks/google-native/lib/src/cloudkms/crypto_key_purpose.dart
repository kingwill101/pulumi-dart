import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The immutable purpose of this CryptoKey.
enum CryptoKeyPurpose(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cryptoKeyPurposeUnspecified("CRYPTO_KEY_PURPOSE_UNSPECIFIED"),
  encryptDecrypt("ENCRYPT_DECRYPT"),
  asymmetricSign("ASYMMETRIC_SIGN"),
  asymmetricDecrypt("ASYMMETRIC_DECRYPT"),
  rawEncryptDecrypt("RAW_ENCRYPT_DECRYPT"),
  mac("MAC");

  static CryptoKeyPurpose fromValue(String value) => switch (value) {
    "CRYPTO_KEY_PURPOSE_UNSPECIFIED" => .cryptoKeyPurposeUnspecified,
    "ENCRYPT_DECRYPT" => .encryptDecrypt,
    "ASYMMETRIC_SIGN" => .asymmetricSign,
    "ASYMMETRIC_DECRYPT" => .asymmetricDecrypt,
    "RAW_ENCRYPT_DECRYPT" => .rawEncryptDecrypt,
    "MAC" => .mac,
    _ => throw ArgumentError('Unknown CryptoKeyPurpose value: $value'),
  };
}
