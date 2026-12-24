import 'package:pulumi/pulumi.dart' as pulumi;

/// The HTTP request method to use for the check. If set to METHOD_UNSPECIFIED then request_method defaults to GET.
enum HttpCheckRequestMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  methodUnspecified("METHOD_UNSPECIFIED"),
  get("GET"),
  post("POST");

  static HttpCheckRequestMethod fromValue(String value) => switch (value) {
    "METHOD_UNSPECIFIED" => .methodUnspecified,
    "GET" => .get,
    "POST" => .post,
    _ => throw ArgumentError('Unknown HttpCheckRequestMethod value: $value'),
  };
}
