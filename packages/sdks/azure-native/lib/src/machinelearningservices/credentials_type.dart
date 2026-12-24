import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Credential type used to authentication with storage.
enum CredentialsType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  accountKey("AccountKey"),
  certificate("Certificate"),
  none("None"),
  sas("Sas"),
  servicePrincipal("ServicePrincipal");

  static CredentialsType fromValue(String value) => switch (value) {
    "AccountKey" => .accountKey,
    "Certificate" => .certificate,
    "None" => .none,
    "Sas" => .sas,
    "ServicePrincipal" => .servicePrincipal,
    _ => throw ArgumentError('Unknown CredentialsType value: $value'),
  };
}
