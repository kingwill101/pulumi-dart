import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of API to create.
/// * `http` creates a REST API
/// * `soap` creates a SOAP pass-through API
/// * `websocket` creates websocket API
/// * `graphql` creates GraphQL API.
/// New types can be added in the future.
enum SoapApiType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  soapToRest("http"),
  soapPassThrough("soap"),
  webSocket("websocket"),
  graphQL("graphql"),
  oData("odata"),
  gRPC("grpc");

  static SoapApiType fromValue(String value) => switch (value) {
    "http" => .soapToRest,
    "soap" => .soapPassThrough,
    "websocket" => .webSocket,
    "graphql" => .graphQL,
    "odata" => .oData,
    "grpc" => .gRPC,
    _ => throw ArgumentError('Unknown SoapApiType value: $value'),
  };
}
