import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the authentication type being used for connecting to the endpoint. Defaults to 'KeyBased'. If 'KeyBased' is selected, a connection string must be specified (at least the primary connection string). If 'IdentityBased' is select, the endpointUri and entityPath properties must be specified.
enum AuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueKeyBased("KeyBased"),
  valueIdentityBased("IdentityBased");

  static AuthenticationType fromValue(String value) => switch (value) {
    "KeyBased" => .valueKeyBased,
    "IdentityBased" => .valueIdentityBased,
    _ => throw ArgumentError('Unknown AuthenticationType value: $value'),
  };
}
