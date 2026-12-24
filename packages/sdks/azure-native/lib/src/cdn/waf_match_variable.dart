import 'package:pulumi/pulumi.dart' as pulumi;

/// Match variable to compare against.
enum WafMatchVariable(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  remoteAddr("RemoteAddr"),
  socketAddr("SocketAddr"),
  requestMethod("RequestMethod"),
  requestHeader("RequestHeader"),
  requestUri("RequestUri"),
  queryString("QueryString"),
  requestBody("RequestBody"),
  cookies("Cookies"),
  postArgs("PostArgs");

  static WafMatchVariable fromValue(String value) => switch (value) {
    "RemoteAddr" => .remoteAddr,
    "SocketAddr" => .socketAddr,
    "RequestMethod" => .requestMethod,
    "RequestHeader" => .requestHeader,
    "RequestUri" => .requestUri,
    "QueryString" => .queryString,
    "RequestBody" => .requestBody,
    "Cookies" => .cookies,
    "PostArgs" => .postArgs,
    _ => throw ArgumentError('Unknown WafMatchVariable value: $value'),
  };
}
