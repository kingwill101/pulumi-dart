import 'package:pulumi/pulumi.dart' as pulumi;

/// The egress settings for the connector, controlling what traffic is diverted through it.
enum ServiceConfigVpcConnectorEgressSettingsCloudfunctionsV2beta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  vpcConnectorEgressSettingsUnspecified(
    "VPC_CONNECTOR_EGRESS_SETTINGS_UNSPECIFIED",
  ),
  privateRangesOnly("PRIVATE_RANGES_ONLY"),
  allTraffic("ALL_TRAFFIC");

  static ServiceConfigVpcConnectorEgressSettingsCloudfunctionsV2beta fromValue(
    String value,
  ) => switch (value) {
    "VPC_CONNECTOR_EGRESS_SETTINGS_UNSPECIFIED" =>
      .vpcConnectorEgressSettingsUnspecified,
    "PRIVATE_RANGES_ONLY" => .privateRangesOnly,
    "ALL_TRAFFIC" => .allTraffic,
    _ => throw ArgumentError(
      'Unknown ServiceConfigVpcConnectorEgressSettingsCloudfunctionsV2beta value: $value',
    ),
  };
}
