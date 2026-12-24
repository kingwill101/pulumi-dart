import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The type of IPv6 access for a cluster.
enum GceClusterConfigPrivateIpv6GoogleAccessDataprocV1beta2(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  privateIpv6GoogleAccessUnspecified("PRIVATE_IPV6_GOOGLE_ACCESS_UNSPECIFIED"),
  inheritFromSubnetwork("INHERIT_FROM_SUBNETWORK"),
  outbound("OUTBOUND"),
  bidirectional("BIDIRECTIONAL");

  static GceClusterConfigPrivateIpv6GoogleAccessDataprocV1beta2 fromValue(
    String value,
  ) => switch (value) {
    "PRIVATE_IPV6_GOOGLE_ACCESS_UNSPECIFIED" =>
      .privateIpv6GoogleAccessUnspecified,
    "INHERIT_FROM_SUBNETWORK" => .inheritFromSubnetwork,
    "OUTBOUND" => .outbound,
    "BIDIRECTIONAL" => .bidirectional,
    _ => throw ArgumentError(
      'Unknown GceClusterConfigPrivateIpv6GoogleAccessDataprocV1beta2 value: $value',
    ),
  };
}
