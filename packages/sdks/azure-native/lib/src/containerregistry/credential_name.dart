import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the credential.
enum CredentialName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCredential1("Credential1");

  static CredentialName fromValue(String value) => switch (value) {
    "Credential1" => .valueCredential1,
    _ => throw ArgumentError('Unknown CredentialName value: $value'),
  };
}
