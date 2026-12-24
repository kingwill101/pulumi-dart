import 'package:pulumi/pulumi.dart' as pulumi;

/// The notification type.
enum NotificationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unspecified("Unspecified"),
  subscriptionNotification("SubscriptionNotification");

  static NotificationType fromValue(String value) => switch (value) {
    "Unspecified" => .unspecified,
    "SubscriptionNotification" => .subscriptionNotification,
    _ => throw ArgumentError('Unknown NotificationType value: $value'),
  };
}
