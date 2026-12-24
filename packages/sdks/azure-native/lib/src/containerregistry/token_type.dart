import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of Auth token.
enum TokenType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePAT("PAT"),
  valueOAuth("OAuth");

  static TokenType fromValue(String value) => switch (value) {
    "PAT" => .valuePAT,
    "OAuth" => .valueOAuth,
    _ => throw ArgumentError('Unknown TokenType value: $value'),
  };
}
