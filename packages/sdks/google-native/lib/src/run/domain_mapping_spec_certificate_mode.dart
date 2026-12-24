import 'package:pulumi/pulumi.dart' as pulumi;

/// The mode of the certificate.
enum DomainMappingSpecCertificateMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  certificateModeUnspecified("CERTIFICATE_MODE_UNSPECIFIED"),
  none("NONE"),
  automatic("AUTOMATIC");

  static DomainMappingSpecCertificateMode fromValue(String value) =>
      switch (value) {
        "CERTIFICATE_MODE_UNSPECIFIED" => .certificateModeUnspecified,
        "NONE" => .none,
        "AUTOMATIC" => .automatic,
        _ => throw ArgumentError(
          'Unknown DomainMappingSpecCertificateMode value: $value',
        ),
      };
}
