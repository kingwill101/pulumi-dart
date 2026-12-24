import 'package:pulumi/pulumi.dart' as pulumi;

/// Request variable to compare with.
enum MatchVariable(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  remoteAddr("RemoteAddr"),
  requestMethod("RequestMethod"),
  queryString("QueryString"),
  postArgs("PostArgs"),
  requestUri("RequestUri"),
  requestHeader("RequestHeader"),
  requestBody("RequestBody"),
  cookies("Cookies"),
  socketAddr("SocketAddr"),
  jA4("JA4");

  static MatchVariable fromValue(String value) => switch (value) {
    "RemoteAddr" => .remoteAddr,
    "RequestMethod" => .requestMethod,
    "QueryString" => .queryString,
    "PostArgs" => .postArgs,
    "RequestUri" => .requestUri,
    "RequestHeader" => .requestHeader,
    "RequestBody" => .requestBody,
    "Cookies" => .cookies,
    "SocketAddr" => .socketAddr,
    "JA4" => .jA4,
    _ => throw ArgumentError('Unknown MatchVariable value: $value'),
  };
}
