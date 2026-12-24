import 'package:pulumi/pulumi.dart' as pulumi;

/// The Credentials type.
enum CredentialType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azureKeyVaultSmb("AzureKeyVaultSmb");

  static CredentialType fromValue(String value) => switch (value) {
    "AzureKeyVaultSmb" => .azureKeyVaultSmb,
    _ => throw ArgumentError('Unknown CredentialType value: $value'),
  };
}
