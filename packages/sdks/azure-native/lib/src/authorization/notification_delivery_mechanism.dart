import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of notification.
enum NotificationDeliveryMechanism(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  email("Email");

  static NotificationDeliveryMechanism fromValue(String value) =>
      switch (value) {
        "Email" => .email,
        _ => throw ArgumentError(
          'Unknown NotificationDeliveryMechanism value: $value',
        ),
      };
}
