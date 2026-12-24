import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Specifies the encoding format of each CertificateAuthority's CA certificate and CRLs. If this is omitted, CA certificates and CRLs will be published in PEM.
enum PublishingOptionsEncodingFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  encodingFormatUnspecified("ENCODING_FORMAT_UNSPECIFIED"),
  pem("PEM"),
  der("DER");

  static PublishingOptionsEncodingFormat fromValue(String value) =>
      switch (value) {
        "ENCODING_FORMAT_UNSPECIFIED" => .encodingFormatUnspecified,
        "PEM" => .pem,
        "DER" => .der,
        _ => throw ArgumentError(
          'Unknown PublishingOptionsEncodingFormat value: $value',
        ),
      };
}
