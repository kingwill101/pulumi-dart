import 'package:pulumi/pulumi.dart' as pulumi;

/// Rest API method for target endpoint.
enum WebActivityMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  gET("GET"),
  pOST("POST"),
  pUT("PUT"),
  dELETE("DELETE");

  static WebActivityMethod fromValue(String value) => switch (value) {
    "GET" => .gET,
    "POST" => .pOST,
    "PUT" => .pUT,
    "DELETE" => .dELETE,
    _ => throw ArgumentError('Unknown WebActivityMethod value: $value'),
  };
}
