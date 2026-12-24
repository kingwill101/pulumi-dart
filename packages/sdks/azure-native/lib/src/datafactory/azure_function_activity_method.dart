import 'package:pulumi/pulumi.dart' as pulumi;

/// Rest API method for target endpoint.
enum AzureFunctionActivityMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  gET("GET"),
  pOST("POST"),
  pUT("PUT"),
  dELETE("DELETE"),
  oPTIONS("OPTIONS"),
  hEAD("HEAD"),
  tRACE("TRACE");

  static AzureFunctionActivityMethod fromValue(String value) => switch (value) {
    "GET" => .gET,
    "POST" => .pOST,
    "PUT" => .pUT,
    "DELETE" => .dELETE,
    "OPTIONS" => .oPTIONS,
    "HEAD" => .hEAD,
    "TRACE" => .tRACE,
    _ => throw ArgumentError(
      'Unknown AzureFunctionActivityMethod value: $value',
    ),
  };
}
