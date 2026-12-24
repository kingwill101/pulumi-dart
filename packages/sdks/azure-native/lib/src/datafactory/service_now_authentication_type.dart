import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication type to use.
enum ServiceNowAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic"),
  oAuth2("OAuth2");

  static ServiceNowAuthenticationType fromValue(String value) =>
      switch (value) {
        "Basic" => .basic,
        "OAuth2" => .oAuth2,
        _ => throw ArgumentError(
          'Unknown ServiceNowAuthenticationType value: $value',
        ),
      };
}
