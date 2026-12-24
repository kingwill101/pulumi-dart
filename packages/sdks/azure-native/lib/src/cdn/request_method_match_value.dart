import 'package:pulumi/pulumi.dart' as pulumi;

enum RequestMethodMatchValue(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  gET("GET"),
  hEAD("HEAD"),
  pOST("POST"),
  pUT("PUT"),
  dELETE("DELETE"),
  oPTIONS("OPTIONS"),
  tRACE("TRACE");

  static RequestMethodMatchValue fromValue(String value) => switch (value) {
    "GET" => .gET,
    "HEAD" => .hEAD,
    "POST" => .pOST,
    "PUT" => .pUT,
    "DELETE" => .dELETE,
    "OPTIONS" => .oPTIONS,
    "TRACE" => .tRACE,
    _ => throw ArgumentError('Unknown RequestMethodMatchValue value: $value'),
  };
}
