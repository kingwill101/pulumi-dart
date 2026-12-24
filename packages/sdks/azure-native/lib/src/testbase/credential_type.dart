import 'package:pulumi/pulumi.dart' as pulumi;

/// Credential type.
enum CredentialType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIntuneAccount("IntuneAccount");

  static CredentialType fromValue(String value) => switch (value) {
    "IntuneAccount" => .valueIntuneAccount,
    _ => throw ArgumentError('Unknown CredentialType value: $value'),
  };
}
