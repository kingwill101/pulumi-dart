import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication type to use.
enum ZendeskAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic"),
  token("Token");

  static ZendeskAuthenticationType fromValue(String value) => switch (value) {
    "Basic" => .basic,
    "Token" => .token,
    _ => throw ArgumentError('Unknown ZendeskAuthenticationType value: $value'),
  };
}
