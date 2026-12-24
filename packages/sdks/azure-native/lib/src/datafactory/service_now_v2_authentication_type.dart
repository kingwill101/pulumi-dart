import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication type to use.
enum ServiceNowV2AuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic"),
  oAuth2("OAuth2");

  static ServiceNowV2AuthenticationType fromValue(String value) =>
      switch (value) {
        "Basic" => .basic,
        "OAuth2" => .oAuth2,
        _ => throw ArgumentError(
          'Unknown ServiceNowV2AuthenticationType value: $value',
        ),
      };
}
