import 'package:pulumi/pulumi.dart' as pulumi;

/// The variable to be evaluated for excluding the request.
enum ExceptionMatchVariable(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  requestUri("RequestUri"),
  socketAddr("SocketAddr"),
  requestHeaderNames("RequestHeaderNames");

  static ExceptionMatchVariable fromValue(String value) => switch (value) {
    "RequestUri" => .requestUri,
    "SocketAddr" => .socketAddr,
    "RequestHeaderNames" => .requestHeaderNames,
    _ => throw ArgumentError('Unknown ExceptionMatchVariable value: $value'),
  };
}
