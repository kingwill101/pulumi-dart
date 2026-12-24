import 'package:pulumi/pulumi.dart' as pulumi;

enum CertificateType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  letsEncrypt("lets_encrypt"),
  custom("custom");

  static CertificateType fromValue(String value) => switch (value) {
    "lets_encrypt" => .letsEncrypt,
    "custom" => .custom,
    _ => throw ArgumentError('Unknown CertificateType value: $value'),
  };
}
