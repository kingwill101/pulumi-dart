import 'package:pulumi/pulumi.dart' as pulumi;

/// The token type. Must be either PersonalAccessToken or Oauth.
enum TokenType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  personalAccessToken("PersonalAccessToken"),
  oauth("Oauth");

  static TokenType fromValue(String value) => switch (value) {
    "PersonalAccessToken" => .personalAccessToken,
    "Oauth" => .oauth,
    _ => throw ArgumentError('Unknown TokenType value: $value'),
  };
}
