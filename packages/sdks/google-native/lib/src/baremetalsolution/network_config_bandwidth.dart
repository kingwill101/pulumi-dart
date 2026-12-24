import 'package:pulumi/pulumi.dart' as pulumi;

/// Interconnect bandwidth. Set only when type is CLIENT.
enum NetworkConfigBandwidth(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  bandwidthUnspecified("BANDWIDTH_UNSPECIFIED"),
  bw1Gbps("BW_1_GBPS"),
  bw2Gbps("BW_2_GBPS"),
  bw5Gbps("BW_5_GBPS"),
  bw10Gbps("BW_10_GBPS");

  static NetworkConfigBandwidth fromValue(String value) => switch (value) {
    "BANDWIDTH_UNSPECIFIED" => .bandwidthUnspecified,
    "BW_1_GBPS" => .bw1Gbps,
    "BW_2_GBPS" => .bw2Gbps,
    "BW_5_GBPS" => .bw5Gbps,
    "BW_10_GBPS" => .bw10Gbps,
    _ => throw ArgumentError('Unknown NetworkConfigBandwidth value: $value'),
  };
}
