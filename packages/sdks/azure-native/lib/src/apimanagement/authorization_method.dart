import 'package:pulumi/pulumi.dart' as pulumi;

enum AuthorizationMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHEAD("HEAD"),
  valueOPTIONS("OPTIONS"),
  valueTRACE("TRACE"),
  valueGET("GET"),
  valuePOST("POST"),
  valuePUT("PUT"),
  valuePATCH("PATCH"),
  valueDELETE("DELETE");

  static AuthorizationMethod fromValue(String value) => switch (value) {
    "HEAD" => .valueHEAD,
    "OPTIONS" => .valueOPTIONS,
    "TRACE" => .valueTRACE,
    "GET" => .valueGET,
    "POST" => .valuePOST,
    "PUT" => .valuePUT,
    "PATCH" => .valuePATCH,
    "DELETE" => .valueDELETE,
    _ => throw ArgumentError('Unknown AuthorizationMethod value: $value'),
  };
}
