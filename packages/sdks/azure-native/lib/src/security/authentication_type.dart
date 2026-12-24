import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication type
enum AuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  accessToken("AccessToken");

  static AuthenticationType fromValue(String value) => switch (value) {
    "AccessToken" => .accessToken,
    _ => throw ArgumentError('Unknown AuthenticationType value: $value'),
  };
}
