import 'package:pulumi/pulumi.dart' as pulumi;

/// The HTTP method to use for the request. The default is POST.
enum HttpRequestHttpMethodCloudtasksV2beta2(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  httpMethodUnspecified("HTTP_METHOD_UNSPECIFIED"),
  post("POST"),
  get("GET"),
  head("HEAD"),
  put("PUT"),
  delete("DELETE"),
  patch("PATCH"),
  options("OPTIONS");

  static HttpRequestHttpMethodCloudtasksV2beta2 fromValue(String value) =>
      switch (value) {
        "HTTP_METHOD_UNSPECIFIED" => .httpMethodUnspecified,
        "POST" => .post,
        "GET" => .get,
        "HEAD" => .head,
        "PUT" => .put,
        "DELETE" => .delete,
        "PATCH" => .patch,
        "OPTIONS" => .options,
        _ => throw ArgumentError(
          'Unknown HttpRequestHttpMethodCloudtasksV2beta2 value: $value',
        ),
      };
}
