import 'package:pulumi/pulumi.dart' as pulumi;

/// The OAuth 2.0 authentication mechanism used for authentication.
enum GoogleBigQueryV2AuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  serviceAuthentication("ServiceAuthentication"),
  userAuthentication("UserAuthentication");

  static GoogleBigQueryV2AuthenticationType fromValue(String value) =>
      switch (value) {
        "ServiceAuthentication" => .serviceAuthentication,
        "UserAuthentication" => .userAuthentication,
        _ => throw ArgumentError(
          'Unknown GoogleBigQueryV2AuthenticationType value: $value',
        ),
      };
}
