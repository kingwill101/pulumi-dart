import 'package:pulumi/pulumi.dart' as pulumi;

/// The HTTP method to use for the request. PATCH and OPTIONS are not permitted.
enum AppEngineHttpTargetHttpMethodCloudschedulerV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  httpMethodUnspecified("HTTP_METHOD_UNSPECIFIED"),
  post("POST"),
  get("GET"),
  head("HEAD"),
  put("PUT"),
  delete("DELETE"),
  patch("PATCH"),
  options("OPTIONS");

  static AppEngineHttpTargetHttpMethodCloudschedulerV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "HTTP_METHOD_UNSPECIFIED" => .httpMethodUnspecified,
    "POST" => .post,
    "GET" => .get,
    "HEAD" => .head,
    "PUT" => .put,
    "DELETE" => .delete,
    "PATCH" => .patch,
    "OPTIONS" => .options,
    _ => throw ArgumentError(
      'Unknown AppEngineHttpTargetHttpMethodCloudschedulerV1beta1 value: $value',
    ),
  };
}
