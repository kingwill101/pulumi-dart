import 'package:pulumi/pulumi.dart' as pulumi;

/// kind of issuer (Issuer or ClusterIssuer).
enum CertManagerIssuerKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  issuer("Issuer"),
  clusterIssuer("ClusterIssuer");

  static CertManagerIssuerKind fromValue(String value) => switch (value) {
    "Issuer" => .issuer,
    "ClusterIssuer" => .clusterIssuer,
    _ => throw ArgumentError('Unknown CertManagerIssuerKind value: $value'),
  };
}
