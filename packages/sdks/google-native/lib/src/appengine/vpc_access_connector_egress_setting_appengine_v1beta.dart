import 'package:pulumi/pulumi.dart' as pulumi;

/// The egress setting for the connector, controlling what traffic is diverted through it.
enum VpcAccessConnectorEgressSettingAppengineV1beta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  egressSettingUnspecified("EGRESS_SETTING_UNSPECIFIED"),
  allTraffic("ALL_TRAFFIC"),
  privateIpRanges("PRIVATE_IP_RANGES");

  static VpcAccessConnectorEgressSettingAppengineV1beta fromValue(
    String value,
  ) => switch (value) {
    "EGRESS_SETTING_UNSPECIFIED" => .egressSettingUnspecified,
    "ALL_TRAFFIC" => .allTraffic,
    "PRIVATE_IP_RANGES" => .privateIpRanges,
    _ => throw ArgumentError(
      'Unknown VpcAccessConnectorEgressSettingAppengineV1beta value: $value',
    ),
  };
}
