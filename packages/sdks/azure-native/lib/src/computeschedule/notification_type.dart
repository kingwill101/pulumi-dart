import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of notification to be sent.
enum NotificationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  email("Email");

  static NotificationType fromValue(String value) => switch (value) {
    "Email" => .email,
    _ => throw ArgumentError('Unknown NotificationType value: $value'),
  };
}
