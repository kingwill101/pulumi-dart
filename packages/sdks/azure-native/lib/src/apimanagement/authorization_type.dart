import 'package:pulumi/pulumi.dart' as pulumi;

/// Authorization type options
enum AuthorizationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  oAuth2("OAuth2");

  static AuthorizationType fromValue(String value) => switch (value) {
    "OAuth2" => .oAuth2,
    _ => throw ArgumentError('Unknown AuthorizationType value: $value'),
  };
}
