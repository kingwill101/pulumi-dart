import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of the webhook at the time the operation was called.
enum WebhookStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("enabled"),
  valueDisabled("disabled");

  static WebhookStatus fromValue(String value) => switch (value) {
    "enabled" => .valueEnabled,
    "disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown WebhookStatus value: $value'),
  };
}
