import 'package:pulumi/pulumi.dart' as pulumi;

/// The endpoint type.
enum NotificationEndpointType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  webhook("Webhook"),
  eventhub("Eventhub");

  static NotificationEndpointType fromValue(String value) => switch (value) {
    "Webhook" => .webhook,
    "Eventhub" => .eventhub,
    _ => throw ArgumentError('Unknown NotificationEndpointType value: $value'),
  };
}
