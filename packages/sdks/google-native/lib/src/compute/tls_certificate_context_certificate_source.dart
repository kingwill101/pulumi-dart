import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines how TLS certificates are obtained.
enum TlsCertificateContextCertificateSource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  invalid("INVALID"),
  usePath("USE_PATH"),
  useSds("USE_SDS");

  static TlsCertificateContextCertificateSource fromValue(String value) =>
      switch (value) {
        "INVALID" => .invalid,
        "USE_PATH" => .usePath,
        "USE_SDS" => .useSds,
        _ => throw ArgumentError(
          'Unknown TlsCertificateContextCertificateSource value: $value',
        ),
      };
}
