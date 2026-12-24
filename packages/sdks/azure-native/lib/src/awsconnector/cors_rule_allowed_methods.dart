import 'package:pulumi/pulumi.dart' as pulumi;

/// CorsRuleAllowedMethods enum
enum CorsRuleAllowedMethods(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dELETE("DELETE"),
  gET("GET"),
  hEAD("HEAD"),
  pOST("POST"),
  pUT("PUT");

  static CorsRuleAllowedMethods fromValue(String value) => switch (value) {
    "DELETE" => .dELETE,
    "GET" => .gET,
    "HEAD" => .hEAD,
    "POST" => .pOST,
    "PUT" => .pUT,
    _ => throw ArgumentError('Unknown CorsRuleAllowedMethods value: $value'),
  };
}
