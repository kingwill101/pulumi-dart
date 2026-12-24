import 'package:pulumi/pulumi.dart' as pulumi;

/// The HTTP method to use for the request. The default is POST. The app's request handler for the task's target URL must be able to handle HTTP requests with this http_method, otherwise the task attempt fails with error code 405 (Method Not Allowed). See [Writing a push task request handler](https://cloud.google.com/appengine/docs/java/taskqueue/push/creating-handlers#writing_a_push_task_request_handler) and the App Engine documentation for your runtime on [How Requests are Handled](https://cloud.google.com/appengine/docs/standard/python3/how-requests-are-handled).
enum AppEngineHttpRequestHttpMethodCloudtasksV2beta2(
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

  static AppEngineHttpRequestHttpMethodCloudtasksV2beta2 fromValue(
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
      'Unknown AppEngineHttpRequestHttpMethodCloudtasksV2beta2 value: $value',
    ),
  };
}
