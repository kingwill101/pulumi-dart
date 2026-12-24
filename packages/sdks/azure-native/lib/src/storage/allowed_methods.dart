import 'package:pulumi/pulumi.dart' as pulumi;

enum AllowedMethods(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDELETE("DELETE"),
  valueGET("GET"),
  valueHEAD("HEAD"),
  valueMERGE("MERGE"),
  valuePOST("POST"),
  valueOPTIONS("OPTIONS"),
  valuePUT("PUT"),
  valuePATCH("PATCH"),
  valueCONNECT("CONNECT"),
  valueTRACE("TRACE");

  static AllowedMethods fromValue(String value) => switch (value) {
    "DELETE" => .valueDELETE,
    "GET" => .valueGET,
    "HEAD" => .valueHEAD,
    "MERGE" => .valueMERGE,
    "POST" => .valuePOST,
    "OPTIONS" => .valueOPTIONS,
    "PUT" => .valuePUT,
    "PATCH" => .valuePATCH,
    "CONNECT" => .valueCONNECT,
    "TRACE" => .valueTRACE,
    _ => throw ArgumentError('Unknown AllowedMethods value: $value'),
  };
}
