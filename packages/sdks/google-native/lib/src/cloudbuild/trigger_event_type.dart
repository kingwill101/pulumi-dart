import 'package:pulumi/pulumi.dart' as pulumi;

/// EventType allows the user to explicitly set the type of event to which this BuildTrigger should respond. This field will be validated against the rest of the configuration if it is set.
enum TriggerEventType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  eventTypeUnspecified("EVENT_TYPE_UNSPECIFIED"),
  repo("REPO"),
  webhook("WEBHOOK"),
  pubsub("PUBSUB"),
  manual("MANUAL");

  static TriggerEventType fromValue(String value) => switch (value) {
    "EVENT_TYPE_UNSPECIFIED" => .eventTypeUnspecified,
    "REPO" => .repo,
    "WEBHOOK" => .webhook,
    "PUBSUB" => .pubsub,
    "MANUAL" => .manual,
    _ => throw ArgumentError('Unknown TriggerEventType value: $value'),
  };
}
