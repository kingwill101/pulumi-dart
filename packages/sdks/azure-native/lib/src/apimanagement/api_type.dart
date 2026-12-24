import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of API.
enum ApiType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHttp("http"),
  valueSoap("soap"),
  valueWebsocket("websocket"),
  valueGraphql("graphql"),
  valueOdata("odata"),
  valueGrpc("grpc");

  static ApiType fromValue(String value) => switch (value) {
    "http" => .valueHttp,
    "soap" => .valueSoap,
    "websocket" => .valueWebsocket,
    "graphql" => .valueGraphql,
    "odata" => .valueOdata,
    "grpc" => .valueGrpc,
    _ => throw ArgumentError('Unknown ApiType value: $value'),
  };
}
