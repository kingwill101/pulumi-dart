import 'package:pulumi/pulumi.dart' as pulumi;

/// Rest API method for target endpoint.
enum WebHookActivityMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pOST("POST");

  static WebHookActivityMethod fromValue(String value) => switch (value) {
    "POST" => .pOST,
    _ => throw ArgumentError('Unknown WebHookActivityMethod value: $value'),
  };
}
