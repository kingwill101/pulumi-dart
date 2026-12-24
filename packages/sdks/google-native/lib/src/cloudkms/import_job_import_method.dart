import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Immutable. The wrapping method to be used for incoming key material.
enum ImportJobImportMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  importMethodUnspecified("IMPORT_METHOD_UNSPECIFIED"),
  rsaOaep3072Sha1Aes256("RSA_OAEP_3072_SHA1_AES_256"),
  rsaOaep4096Sha1Aes256("RSA_OAEP_4096_SHA1_AES_256"),
  rsaOaep3072Sha256Aes256("RSA_OAEP_3072_SHA256_AES_256"),
  rsaOaep4096Sha256Aes256("RSA_OAEP_4096_SHA256_AES_256"),
  rsaOaep3072Sha256("RSA_OAEP_3072_SHA256"),
  rsaOaep4096Sha256("RSA_OAEP_4096_SHA256");

  static ImportJobImportMethod fromValue(String value) => switch (value) {
    "IMPORT_METHOD_UNSPECIFIED" => .importMethodUnspecified,
    "RSA_OAEP_3072_SHA1_AES_256" => .rsaOaep3072Sha1Aes256,
    "RSA_OAEP_4096_SHA1_AES_256" => .rsaOaep4096Sha1Aes256,
    "RSA_OAEP_3072_SHA256_AES_256" => .rsaOaep3072Sha256Aes256,
    "RSA_OAEP_4096_SHA256_AES_256" => .rsaOaep4096Sha256Aes256,
    "RSA_OAEP_3072_SHA256" => .rsaOaep3072Sha256,
    "RSA_OAEP_4096_SHA256" => .rsaOaep4096Sha256,
    _ => throw ArgumentError('Unknown ImportJobImportMethod value: $value'),
  };
}
