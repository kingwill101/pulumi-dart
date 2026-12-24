import 'package:pulumi/pulumi.dart' as pulumi;

/// Potential issues with the underlying Pub/Sub subscription configuration. Only populated on get requests.
enum WebhookConfigState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  ok("OK"),
  secretDeleted("SECRET_DELETED");

  static WebhookConfigState fromValue(String value) => switch (value) {
    "STATE_UNSPECIFIED" => .stateUnspecified,
    "OK" => .ok,
    "SECRET_DELETED" => .secretDeleted,
    _ => throw ArgumentError('Unknown WebhookConfigState value: $value'),
  };
}
