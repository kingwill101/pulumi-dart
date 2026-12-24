import 'package:pulumi/pulumi.dart' as pulumi;

/// The event hub type.
enum EventHubType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notification("Notification"),
  hook("Hook");

  static EventHubType fromValue(String value) => switch (value) {
    "Notification" => .notification,
    "Hook" => .hook,
    _ => throw ArgumentError('Unknown EventHubType value: $value'),
  };
}
