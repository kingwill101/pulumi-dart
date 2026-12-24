import 'package:pulumi/pulumi.dart' as pulumi;

/// The HTTP method to use for the request. When specified, it overrides HttpRequest for the task. Note that if the value is set to HttpMethod the HttpRequest of the task will be ignored at execution time.
enum HttpTargetHttpMethodCloudtasksV2beta2(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  httpMethodUnspecified("HTTP_METHOD_UNSPECIFIED"),
  post("POST"),
  get("GET"),
  head("HEAD"),
  put("PUT"),
  delete("DELETE"),
  patch("PATCH"),
  options("OPTIONS");

  static HttpTargetHttpMethodCloudtasksV2beta2 fromValue(String value) =>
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
          'Unknown HttpTargetHttpMethodCloudtasksV2beta2 value: $value',
        ),
      };
}
