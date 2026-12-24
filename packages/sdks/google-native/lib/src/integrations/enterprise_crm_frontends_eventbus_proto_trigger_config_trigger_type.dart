import 'package:pulumi/pulumi.dart' as pulumi;

enum EnterpriseCrmFrontendsEventbusProtoTriggerConfigTriggerType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unknown("UNKNOWN"),
  cloudPubsub("CLOUD_PUBSUB"),
  goops("GOOPS"),
  sfdcSync("SFDC_SYNC"),
  cron("CRON"),
  api("API"),
  manifoldTrigger("MANIFOLD_TRIGGER"),
  datalayerDataChange("DATALAYER_DATA_CHANGE"),
  sfdcChannel("SFDC_CHANNEL"),
  cloudPubsubExternal("CLOUD_PUBSUB_EXTERNAL"),
  sfdcCdcChannel("SFDC_CDC_CHANNEL"),
  sfdcPlatformEventsChannel("SFDC_PLATFORM_EVENTS_CHANNEL"),
  cloudScheduler("CLOUD_SCHEDULER"),
  integrationConnectorTrigger("INTEGRATION_CONNECTOR_TRIGGER"),
  privateTrigger("PRIVATE_TRIGGER");

  static EnterpriseCrmFrontendsEventbusProtoTriggerConfigTriggerType fromValue(
    String value,
  ) => switch (value) {
    "UNKNOWN" => .unknown,
    "CLOUD_PUBSUB" => .cloudPubsub,
    "GOOPS" => .goops,
    "SFDC_SYNC" => .sfdcSync,
    "CRON" => .cron,
    "API" => .api,
    "MANIFOLD_TRIGGER" => .manifoldTrigger,
    "DATALAYER_DATA_CHANGE" => .datalayerDataChange,
    "SFDC_CHANNEL" => .sfdcChannel,
    "CLOUD_PUBSUB_EXTERNAL" => .cloudPubsubExternal,
    "SFDC_CDC_CHANNEL" => .sfdcCdcChannel,
    "SFDC_PLATFORM_EVENTS_CHANNEL" => .sfdcPlatformEventsChannel,
    "CLOUD_SCHEDULER" => .cloudScheduler,
    "INTEGRATION_CONNECTOR_TRIGGER" => .integrationConnectorTrigger,
    "PRIVATE_TRIGGER" => .privateTrigger,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmFrontendsEventbusProtoTriggerConfigTriggerType value: $value',
    ),
  };
}
