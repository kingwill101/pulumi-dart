import 'package:pulumi/pulumi.dart' as pulumi;

enum Method(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueANY("ANY"),
  valueGET("GET"),
  valuePUT("PUT"),
  valuePOST("POST"),
  valueDELETE("DELETE"),
  valuePATCH("PATCH"),
  valueOPTIONS("OPTIONS"),
  valueHEAD("HEAD");

  static Method fromValue(String value) => switch (value) {
    "ANY" => .valueANY,
    "GET" => .valueGET,
    "PUT" => .valuePUT,
    "POST" => .valuePOST,
    "DELETE" => .valueDELETE,
    "PATCH" => .valuePATCH,
    "OPTIONS" => .valueOPTIONS,
    "HEAD" => .valueHEAD,
    _ => throw ArgumentError('Unknown Method value: $value'),
  };
}
