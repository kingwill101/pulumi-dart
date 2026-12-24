import 'package:pulumi/pulumi.dart' as pulumi;

/// Identity Provider Type identifier.
enum IdentityProviderType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFacebook("facebook"),
  valueGoogle("google"),
  valueMicrosoft("microsoft"),
  valueTwitter("twitter"),
  valueAad("aad"),
  valueAadB2C("aadB2C");

  static IdentityProviderType fromValue(String value) => switch (value) {
    "facebook" => .valueFacebook,
    "google" => .valueGoogle,
    "microsoft" => .valueMicrosoft,
    "twitter" => .valueTwitter,
    "aad" => .valueAad,
    "aadB2C" => .valueAadB2C,
    _ => throw ArgumentError('Unknown IdentityProviderType value: $value'),
  };
}
