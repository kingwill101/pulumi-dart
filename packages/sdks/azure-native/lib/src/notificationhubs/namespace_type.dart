import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines values for NamespaceType.
enum NamespaceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  messaging("Messaging"),
  notificationHub("NotificationHub");

  static NamespaceType fromValue(String value) => switch (value) {
    "Messaging" => .messaging,
    "NotificationHub" => .notificationHub,
    _ => throw ArgumentError('Unknown NamespaceType value: $value'),
  };
}
