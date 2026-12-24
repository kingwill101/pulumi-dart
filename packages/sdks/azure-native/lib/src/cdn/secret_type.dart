import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the secret resource.
enum SecretType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  urlSigningKey("UrlSigningKey"),
  customerCertificate("CustomerCertificate"),
  managedCertificate("ManagedCertificate"),
  azureFirstPartyManagedCertificate("AzureFirstPartyManagedCertificate");

  static SecretType fromValue(String value) => switch (value) {
    "UrlSigningKey" => .urlSigningKey,
    "CustomerCertificate" => .customerCertificate,
    "ManagedCertificate" => .managedCertificate,
    "AzureFirstPartyManagedCertificate" => .azureFirstPartyManagedCertificate,
    _ => throw ArgumentError('Unknown SecretType value: $value'),
  };
}
