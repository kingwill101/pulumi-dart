import 'package:pulumi/pulumi.dart' as pulumi;

/// The OAuth 2.0 authentication mechanism used for authentication. ServiceAuthentication can only be used on self-hosted IR.
enum GoogleBigQueryAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  serviceAuthentication("ServiceAuthentication"),
  userAuthentication("UserAuthentication");

  static GoogleBigQueryAuthenticationType fromValue(String value) =>
      switch (value) {
        "ServiceAuthentication" => .serviceAuthentication,
        "UserAuthentication" => .userAuthentication,
        _ => throw ArgumentError(
          'Unknown GoogleBigQueryAuthenticationType value: $value',
        ),
      };
}
