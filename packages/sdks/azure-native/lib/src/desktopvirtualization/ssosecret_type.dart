import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of single sign on Secret Type.
enum SSOSecretType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSharedKey("SharedKey"),
  valueCertificate("Certificate"),
  valueSharedKeyInKeyVault("SharedKeyInKeyVault"),
  valueCertificateInKeyVault("CertificateInKeyVault");

  static SSOSecretType fromValue(String value) => switch (value) {
    "SharedKey" => .valueSharedKey,
    "Certificate" => .valueCertificate,
    "SharedKeyInKeyVault" => .valueSharedKeyInKeyVault,
    "CertificateInKeyVault" => .valueCertificateInKeyVault,
    _ => throw ArgumentError('Unknown SSOSecretType value: $value'),
  };
}
