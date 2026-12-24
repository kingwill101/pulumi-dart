import 'package:pulumi/pulumi.dart' as pulumi;

/// The HTTP method, default value GET.
enum HttpMethodVerb(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGET("GET"),
  valuePOST("POST"),
  valuePUT("PUT"),
  valueDELETE("DELETE");

  static HttpMethodVerb fromValue(String value) => switch (value) {
    "GET" => .valueGET,
    "POST" => .valuePOST,
    "PUT" => .valuePUT,
    "DELETE" => .valueDELETE,
    _ => throw ArgumentError('Unknown HttpMethodVerb value: $value'),
  };
}
