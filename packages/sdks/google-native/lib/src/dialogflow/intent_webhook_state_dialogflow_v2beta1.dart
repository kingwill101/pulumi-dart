import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Indicates whether webhooks are enabled for the intent.
enum IntentWebhookStateDialogflowV2beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  webhookStateUnspecified("WEBHOOK_STATE_UNSPECIFIED"),
  webhookStateEnabled("WEBHOOK_STATE_ENABLED"),
  webhookStateEnabledForSlotFilling("WEBHOOK_STATE_ENABLED_FOR_SLOT_FILLING");

  static IntentWebhookStateDialogflowV2beta1 fromValue(String value) =>
      switch (value) {
        "WEBHOOK_STATE_UNSPECIFIED" => .webhookStateUnspecified,
        "WEBHOOK_STATE_ENABLED" => .webhookStateEnabled,
        "WEBHOOK_STATE_ENABLED_FOR_SLOT_FILLING" =>
          .webhookStateEnabledForSlotFilling,
        _ => throw ArgumentError(
          'Unknown IntentWebhookStateDialogflowV2beta1 value: $value',
        ),
      };
}
