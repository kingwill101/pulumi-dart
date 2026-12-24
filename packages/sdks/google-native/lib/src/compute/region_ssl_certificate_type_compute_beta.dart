import 'package:pulumi/pulumi.dart' as pulumi;

/// (Optional) Specifies the type of SSL certificate, either "SELF_MANAGED" or "MANAGED". If not specified, the certificate is self-managed and the fields certificate and private_key are used.
enum RegionSslCertificateTypeComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  managed("MANAGED"),
  selfManaged("SELF_MANAGED"),
  typeUnspecified("TYPE_UNSPECIFIED");

  static RegionSslCertificateTypeComputeBeta fromValue(String value) =>
      switch (value) {
        "MANAGED" => .managed,
        "SELF_MANAGED" => .selfManaged,
        "TYPE_UNSPECIFIED" => .typeUnspecified,
        _ => throw ArgumentError(
          'Unknown RegionSslCertificateTypeComputeBeta value: $value',
        ),
      };
}
