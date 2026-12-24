import 'package:pulumi/pulumi.dart' as pulumi;

/// Kind of API. For example, REST or GraphQL.
enum ApiKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  rest("rest"),
  graphql("graphql"),
  grpc("grpc"),
  soap("soap"),
  webhook("webhook"),
  websocket("websocket");

  static ApiKind fromValue(String value) => switch (value) {
    "rest" => .rest,
    "graphql" => .graphql,
    "grpc" => .grpc,
    "soap" => .soap,
    "webhook" => .webhook,
    "websocket" => .websocket,
    _ => throw ArgumentError('Unknown ApiKind value: $value'),
  };
}
