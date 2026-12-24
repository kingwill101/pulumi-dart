import 'package:pulumi/pulumi.dart' as pulumi;

/// Credential reference type.
enum CredentialReferenceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  credentialReference("CredentialReference");

  static CredentialReferenceType fromValue(String value) => switch (value) {
    "CredentialReference" => .credentialReference,
    _ => throw ArgumentError('Unknown CredentialReferenceType value: $value'),
  };
}
