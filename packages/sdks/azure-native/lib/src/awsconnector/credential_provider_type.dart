import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum CredentialProviderType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sECRETSMANAGER("SECRETS_MANAGER");

  static CredentialProviderType fromValue(String value) => switch (value) {
    "SECRETS_MANAGER" => .sECRETSMANAGER,
    _ => throw ArgumentError('Unknown CredentialProviderType value: $value'),
  };
}
