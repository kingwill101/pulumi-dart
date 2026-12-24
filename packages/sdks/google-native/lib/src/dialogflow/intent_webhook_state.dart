import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Indicates whether webhooks are enabled for the intent.
enum IntentWebhookState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  webhookStateUnspecified("WEBHOOK_STATE_UNSPECIFIED"),
  webhookStateEnabled("WEBHOOK_STATE_ENABLED"),
  webhookStateEnabledForSlotFilling("WEBHOOK_STATE_ENABLED_FOR_SLOT_FILLING");

  static IntentWebhookState fromValue(String value) => switch (value) {
    "WEBHOOK_STATE_UNSPECIFIED" => .webhookStateUnspecified,
    "WEBHOOK_STATE_ENABLED" => .webhookStateEnabled,
    "WEBHOOK_STATE_ENABLED_FOR_SLOT_FILLING" =>
      .webhookStateEnabledForSlotFilling,
    _ => throw ArgumentError('Unknown IntentWebhookState value: $value'),
  };
}
