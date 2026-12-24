import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Credential type used to authentication with storage.
enum SecretsType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  accountKey("AccountKey"),
  certificate("Certificate"),
  sas("Sas"),
  servicePrincipal("ServicePrincipal");

  static SecretsType fromValue(String value) => switch (value) {
    "AccountKey" => .accountKey,
    "Certificate" => .certificate,
    "Sas" => .sas,
    "ServicePrincipal" => .servicePrincipal,
    _ => throw ArgumentError('Unknown SecretsType value: $value'),
  };
}
