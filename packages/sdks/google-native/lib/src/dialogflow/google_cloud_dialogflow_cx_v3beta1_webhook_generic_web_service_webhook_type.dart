import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Type of the webhook.
enum GoogleCloudDialogflowCxV3beta1WebhookGenericWebServiceWebhookType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  webhookTypeUnspecified("WEBHOOK_TYPE_UNSPECIFIED"),
  standard("STANDARD"),
  flexible("FLEXIBLE");

  static GoogleCloudDialogflowCxV3beta1WebhookGenericWebServiceWebhookType
  fromValue(String value) => switch (value) {
    "WEBHOOK_TYPE_UNSPECIFIED" => .webhookTypeUnspecified,
    "STANDARD" => .standard,
    "FLEXIBLE" => .flexible,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowCxV3beta1WebhookGenericWebServiceWebhookType value: $value',
    ),
  };
}
