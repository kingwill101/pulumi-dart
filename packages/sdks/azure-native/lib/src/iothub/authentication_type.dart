import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies authentication type being used for connecting to the storage account.
enum AuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueKeyBased("keyBased"),
  valueIdentityBased("identityBased");

  static AuthenticationType fromValue(String value) => switch (value) {
    "keyBased" => .valueKeyBased,
    "identityBased" => .valueIdentityBased,
    _ => throw ArgumentError('Unknown AuthenticationType value: $value'),
  };
}
