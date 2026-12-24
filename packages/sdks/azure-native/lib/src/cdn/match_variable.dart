import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the condition for the delivery rule.
enum MatchVariable(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  remoteAddress("RemoteAddress"),
  requestMethod("RequestMethod"),
  queryString("QueryString"),
  postArgs("PostArgs"),
  requestUri("RequestUri"),
  requestHeader("RequestHeader"),
  requestBody("RequestBody"),
  requestScheme("RequestScheme"),
  urlPath("UrlPath"),
  urlFileExtension("UrlFileExtension"),
  urlFileName("UrlFileName"),
  httpVersion("HttpVersion"),
  cookies("Cookies"),
  isDevice("IsDevice"),
  socketAddr("SocketAddr"),
  clientPort("ClientPort"),
  serverPort("ServerPort"),
  hostName("HostName"),
  sslProtocol("SslProtocol");

  static MatchVariable fromValue(String value) => switch (value) {
    "RemoteAddress" => .remoteAddress,
    "RequestMethod" => .requestMethod,
    "QueryString" => .queryString,
    "PostArgs" => .postArgs,
    "RequestUri" => .requestUri,
    "RequestHeader" => .requestHeader,
    "RequestBody" => .requestBody,
    "RequestScheme" => .requestScheme,
    "UrlPath" => .urlPath,
    "UrlFileExtension" => .urlFileExtension,
    "UrlFileName" => .urlFileName,
    "HttpVersion" => .httpVersion,
    "Cookies" => .cookies,
    "IsDevice" => .isDevice,
    "SocketAddr" => .socketAddr,
    "ClientPort" => .clientPort,
    "ServerPort" => .serverPort,
    "HostName" => .hostName,
    "SslProtocol" => .sslProtocol,
    _ => throw ArgumentError('Unknown MatchVariable value: $value'),
  };
}
