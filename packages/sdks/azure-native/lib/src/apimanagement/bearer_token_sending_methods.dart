import 'package:pulumi/pulumi.dart' as pulumi;

/// Form of an authorization grant, which the client uses to request the access token.
enum BearerTokenSendingMethods(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAuthorizationHeader("authorizationHeader"),
  valueQuery("query");

  static BearerTokenSendingMethods fromValue(String value) => switch (value) {
    "authorizationHeader" => .valueAuthorizationHeader,
    "query" => .valueQuery,
    _ => throw ArgumentError('Unknown BearerTokenSendingMethods value: $value'),
  };
}
