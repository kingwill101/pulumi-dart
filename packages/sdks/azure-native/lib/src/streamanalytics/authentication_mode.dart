import 'package:pulumi/pulumi.dart' as pulumi;

/// Authentication Mode.
enum AuthenticationMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMsi("Msi"),
  valueUserToken("UserToken"),
  valueConnectionString("ConnectionString");

  static AuthenticationMode fromValue(String value) => switch (value) {
    "Msi" => .valueMsi,
    "UserToken" => .valueUserToken,
    "ConnectionString" => .valueConnectionString,
    _ => throw ArgumentError('Unknown AuthenticationMode value: $value'),
  };
}
