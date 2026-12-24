import 'package:pulumi/pulumi.dart' as pulumi;

/// Match Variable
enum RulesEngineMatchVariable(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  isMobile("IsMobile"),
  remoteAddr("RemoteAddr"),
  requestMethod("RequestMethod"),
  queryString("QueryString"),
  postArgs("PostArgs"),
  requestUri("RequestUri"),
  requestPath("RequestPath"),
  requestFilename("RequestFilename"),
  requestFilenameExtension("RequestFilenameExtension"),
  requestHeader("RequestHeader"),
  requestBody("RequestBody"),
  requestScheme("RequestScheme");

  static RulesEngineMatchVariable fromValue(String value) => switch (value) {
    "IsMobile" => .isMobile,
    "RemoteAddr" => .remoteAddr,
    "RequestMethod" => .requestMethod,
    "QueryString" => .queryString,
    "PostArgs" => .postArgs,
    "RequestUri" => .requestUri,
    "RequestPath" => .requestPath,
    "RequestFilename" => .requestFilename,
    "RequestFilenameExtension" => .requestFilenameExtension,
    "RequestHeader" => .requestHeader,
    "RequestBody" => .requestBody,
    "RequestScheme" => .requestScheme,
    _ => throw ArgumentError('Unknown RulesEngineMatchVariable value: $value'),
  };
}
