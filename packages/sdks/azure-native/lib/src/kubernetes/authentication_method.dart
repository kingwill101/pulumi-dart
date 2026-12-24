import 'package:pulumi/pulumi.dart' as pulumi;

/// The mode of client authentication.
enum AuthenticationMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueToken("Token"),
  valueAAD("AAD");

  static AuthenticationMethod fromValue(String value) => switch (value) {
    "Token" => .valueToken,
    "AAD" => .valueAAD,
    _ => throw ArgumentError('Unknown AuthenticationMethod value: $value'),
  };
}
