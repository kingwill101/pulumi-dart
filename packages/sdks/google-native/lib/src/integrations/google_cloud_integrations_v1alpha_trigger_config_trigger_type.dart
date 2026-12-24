import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Type of trigger
enum GoogleCloudIntegrationsV1alphaTriggerConfigTriggerType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  triggerTypeUnspecified("TRIGGER_TYPE_UNSPECIFIED"),
  cron("CRON"),
  api("API"),
  sfdcChannel("SFDC_CHANNEL"),
  cloudPubsubExternal("CLOUD_PUBSUB_EXTERNAL"),
  sfdcCdcChannel("SFDC_CDC_CHANNEL"),
  cloudScheduler("CLOUD_SCHEDULER"),
  integrationConnectorTrigger("INTEGRATION_CONNECTOR_TRIGGER"),
  privateTrigger("PRIVATE_TRIGGER");

  static GoogleCloudIntegrationsV1alphaTriggerConfigTriggerType fromValue(
    String value,
  ) => switch (value) {
    "TRIGGER_TYPE_UNSPECIFIED" => .triggerTypeUnspecified,
    "CRON" => .cron,
    "API" => .api,
    "SFDC_CHANNEL" => .sfdcChannel,
    "CLOUD_PUBSUB_EXTERNAL" => .cloudPubsubExternal,
    "SFDC_CDC_CHANNEL" => .sfdcCdcChannel,
    "CLOUD_SCHEDULER" => .cloudScheduler,
    "INTEGRATION_CONNECTOR_TRIGGER" => .integrationConnectorTrigger,
    "PRIVATE_TRIGGER" => .privateTrigger,
    _ => throw ArgumentError(
      'Unknown GoogleCloudIntegrationsV1alphaTriggerConfigTriggerType value: $value',
    ),
  };
}
