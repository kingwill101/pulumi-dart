import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The scope of the certificate.
enum CertificateScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("DEFAULT"),
  edgeCache("EDGE_CACHE"),
  allRegions("ALL_REGIONS");

  static CertificateScope fromValue(String value) => switch (value) {
    "DEFAULT" => .default_,
    "EDGE_CACHE" => .edgeCache,
    "ALL_REGIONS" => .allRegions,
    _ => throw ArgumentError('Unknown CertificateScope value: $value'),
  };
}
