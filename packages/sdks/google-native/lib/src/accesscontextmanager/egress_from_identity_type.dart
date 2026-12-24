import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the type of identities that are allowed access to outside the perimeter. If left unspecified, then members of `identities` field will be allowed access.
enum EgressFromIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  identityTypeUnspecified("IDENTITY_TYPE_UNSPECIFIED"),
  anyIdentity("ANY_IDENTITY"),
  anyUserAccount("ANY_USER_ACCOUNT"),
  anyServiceAccount("ANY_SERVICE_ACCOUNT");

  static EgressFromIdentityType fromValue(String value) => switch (value) {
    "IDENTITY_TYPE_UNSPECIFIED" => .identityTypeUnspecified,
    "ANY_IDENTITY" => .anyIdentity,
    "ANY_USER_ACCOUNT" => .anyUserAccount,
    "ANY_SERVICE_ACCOUNT" => .anyServiceAccount,
    _ => throw ArgumentError('Unknown EgressFromIdentityType value: $value'),
  };
}
