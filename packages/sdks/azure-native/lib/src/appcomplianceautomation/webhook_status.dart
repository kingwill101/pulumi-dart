import 'package:pulumi/pulumi.dart' as pulumi;

/// Webhook status.
enum WebhookStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static WebhookStatus fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown WebhookStatus value: $value'),
  };
}
