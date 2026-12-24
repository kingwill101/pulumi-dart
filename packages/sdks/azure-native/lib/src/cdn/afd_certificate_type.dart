import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the source of the SSL certificate.
enum AfdCertificateType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  customerCertificate("CustomerCertificate"),
  managedCertificate("ManagedCertificate"),
  azureFirstPartyManagedCertificate("AzureFirstPartyManagedCertificate");

  static AfdCertificateType fromValue(String value) => switch (value) {
    "CustomerCertificate" => .customerCertificate,
    "ManagedCertificate" => .managedCertificate,
    "AzureFirstPartyManagedCertificate" => .azureFirstPartyManagedCertificate,
    _ => throw ArgumentError('Unknown AfdCertificateType value: $value'),
  };
}
