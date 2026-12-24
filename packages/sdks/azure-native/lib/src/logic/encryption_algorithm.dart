import 'package:pulumi/pulumi.dart' as pulumi;

/// The encryption algorithm.
enum EncryptionAlgorithm(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueNone("None"),
  valueDES3("DES3"),
  valueRC2("RC2"),
  valueAES128("AES128"),
  valueAES192("AES192"),
  valueAES256("AES256");

  static EncryptionAlgorithm fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "None" => .valueNone,
    "DES3" => .valueDES3,
    "RC2" => .valueRC2,
    "AES128" => .valueAES128,
    "AES192" => .valueAES192,
    "AES256" => .valueAES256,
    _ => throw ArgumentError('Unknown EncryptionAlgorithm value: $value'),
  };
}
