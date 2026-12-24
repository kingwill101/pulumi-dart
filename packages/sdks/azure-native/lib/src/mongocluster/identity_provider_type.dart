import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of identity provider that the user belongs to.
enum IdentityProviderType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  microsoftEntraID("MicrosoftEntraID");

  static IdentityProviderType fromValue(String value) => switch (value) {
    "MicrosoftEntraID" => .microsoftEntraID,
    _ => throw ArgumentError('Unknown IdentityProviderType value: $value'),
  };
}
