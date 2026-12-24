import 'package:pulumi/pulumi.dart' as pulumi;

/// Potential issues with the underlying Pub/Sub subscription configuration. Only populated on get requests.
enum PubsubConfigState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  ok("OK"),
  subscriptionDeleted("SUBSCRIPTION_DELETED"),
  topicDeleted("TOPIC_DELETED"),
  subscriptionMisconfigured("SUBSCRIPTION_MISCONFIGURED");

  static PubsubConfigState fromValue(String value) => switch (value) {
    "STATE_UNSPECIFIED" => .stateUnspecified,
    "OK" => .ok,
    "SUBSCRIPTION_DELETED" => .subscriptionDeleted,
    "TOPIC_DELETED" => .topicDeleted,
    "SUBSCRIPTION_MISCONFIGURED" => .subscriptionMisconfigured,
    _ => throw ArgumentError('Unknown PubsubConfigState value: $value'),
  };
}
