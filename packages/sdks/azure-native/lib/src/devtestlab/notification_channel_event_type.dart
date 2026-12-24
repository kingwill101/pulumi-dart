import 'package:pulumi/pulumi.dart' as pulumi;

/// The event type for which this notification is enabled (i.e. AutoShutdown, Cost)
enum NotificationChannelEventType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  autoShutdown("AutoShutdown"),
  cost("Cost");

  static NotificationChannelEventType fromValue(String value) =>
      switch (value) {
        "AutoShutdown" => .autoShutdown,
        "Cost" => .cost,
        _ => throw ArgumentError(
          'Unknown NotificationChannelEventType value: $value',
        ),
      };
}
