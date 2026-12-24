import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. HTTP method for the flexible webhook calls. Standard webhook always uses POST.
enum GoogleCloudDialogflowCxV3beta1WebhookGenericWebServiceHttpMethod(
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

  static GoogleCloudDialogflowCxV3beta1WebhookGenericWebServiceHttpMethod
  fromValue(String value) => switch (value) {
    "HTTP_METHOD_UNSPECIFIED" => .httpMethodUnspecified,
    "POST" => .post,
    "GET" => .get,
    "HEAD" => .head,
    "PUT" => .put,
    "DELETE" => .delete,
    "PATCH" => .patch,
    "OPTIONS" => .options,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowCxV3beta1WebhookGenericWebServiceHttpMethod value: $value',
    ),
  };
}
