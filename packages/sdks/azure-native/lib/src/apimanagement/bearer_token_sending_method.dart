import 'package:pulumi/pulumi.dart' as pulumi;

enum BearerTokenSendingMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAuthorizationHeader("authorizationHeader"),
  valueQuery("query");

  static BearerTokenSendingMethod fromValue(String value) => switch (value) {
    "authorizationHeader" => .valueAuthorizationHeader,
    "query" => .valueQuery,
    _ => throw ArgumentError('Unknown BearerTokenSendingMethod value: $value'),
  };
}
