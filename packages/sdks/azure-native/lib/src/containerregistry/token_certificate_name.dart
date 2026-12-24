import 'package:pulumi/pulumi.dart' as pulumi;

enum TokenCertificateName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCertificate1("certificate1"),
  valueCertificate2("certificate2");

  static TokenCertificateName fromValue(String value) => switch (value) {
    "certificate1" => .valueCertificate1,
    "certificate2" => .valueCertificate2,
    _ => throw ArgumentError('Unknown TokenCertificateName value: $value'),
  };
}
