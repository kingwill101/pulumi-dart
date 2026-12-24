import 'package:pulumi/pulumi.dart' as pulumi;

/// Which HTTP method to use for the request.
enum HttpTargetHttpMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  httpMethodUnspecified("HTTP_METHOD_UNSPECIFIED"),
  post("POST"),
  get("GET"),
  head("HEAD"),
  put("PUT"),
  delete("DELETE"),
  patch("PATCH"),
  options("OPTIONS");

  static HttpTargetHttpMethod fromValue(String value) => switch (value) {
    "HTTP_METHOD_UNSPECIFIED" => .httpMethodUnspecified,
    "POST" => .post,
    "GET" => .get,
    "HEAD" => .head,
    "PUT" => .put,
    "DELETE" => .delete,
    "PATCH" => .patch,
    "OPTIONS" => .options,
    _ => throw ArgumentError('Unknown HttpTargetHttpMethod value: $value'),
  };
}
