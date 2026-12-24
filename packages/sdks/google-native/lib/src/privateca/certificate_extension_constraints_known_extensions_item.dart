import 'package:pulumi/pulumi.dart' as pulumi;

enum CertificateExtensionConstraintsKnownExtensionsItem(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  knownCertificateExtensionUnspecified(
    "KNOWN_CERTIFICATE_EXTENSION_UNSPECIFIED",
  ),
  baseKeyUsage("BASE_KEY_USAGE"),
  extendedKeyUsage("EXTENDED_KEY_USAGE"),
  caOptions("CA_OPTIONS"),
  policyIds("POLICY_IDS"),
  aiaOcspServers("AIA_OCSP_SERVERS"),
  nameConstraints("NAME_CONSTRAINTS");

  static CertificateExtensionConstraintsKnownExtensionsItem fromValue(
    String value,
  ) => switch (value) {
    "KNOWN_CERTIFICATE_EXTENSION_UNSPECIFIED" =>
      .knownCertificateExtensionUnspecified,
    "BASE_KEY_USAGE" => .baseKeyUsage,
    "EXTENDED_KEY_USAGE" => .extendedKeyUsage,
    "CA_OPTIONS" => .caOptions,
    "POLICY_IDS" => .policyIds,
    "AIA_OCSP_SERVERS" => .aiaOcspServers,
    "NAME_CONSTRAINTS" => .nameConstraints,
    _ => throw ArgumentError(
      'Unknown CertificateExtensionConstraintsKnownExtensionsItem value: $value',
    ),
  };
}
