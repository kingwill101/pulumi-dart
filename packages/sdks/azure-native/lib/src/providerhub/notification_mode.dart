import 'package:pulumi/pulumi.dart' as pulumi;

/// The notification mode.
enum NotificationMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  eventHub("EventHub"),
  webHook("WebHook");

  static NotificationMode fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "EventHub" => .eventHub,
    "WebHook" => .webHook,
    _ => throw ArgumentError('Unknown NotificationMode value: $value'),
  };
}
