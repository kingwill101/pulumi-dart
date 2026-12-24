import 'package:pulumi/pulumi.dart' as pulumi;

/// The desired state of IPv6 connectivity to Google Services. By default, no private IPv6 access to or from Google Services (all access will be via IPv4)
enum NetworkConfigPrivateIpv6GoogleAccessContainerV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  privateIpv6GoogleAccessUnspecified("PRIVATE_IPV6_GOOGLE_ACCESS_UNSPECIFIED"),
  privateIpv6GoogleAccessDisabled("PRIVATE_IPV6_GOOGLE_ACCESS_DISABLED"),
  privateIpv6GoogleAccessToGoogle("PRIVATE_IPV6_GOOGLE_ACCESS_TO_GOOGLE"),
  privateIpv6GoogleAccessBidirectional(
    "PRIVATE_IPV6_GOOGLE_ACCESS_BIDIRECTIONAL",
  );

  static NetworkConfigPrivateIpv6GoogleAccessContainerV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "PRIVATE_IPV6_GOOGLE_ACCESS_UNSPECIFIED" =>
      .privateIpv6GoogleAccessUnspecified,
    "PRIVATE_IPV6_GOOGLE_ACCESS_DISABLED" => .privateIpv6GoogleAccessDisabled,
    "PRIVATE_IPV6_GOOGLE_ACCESS_TO_GOOGLE" => .privateIpv6GoogleAccessToGoogle,
    "PRIVATE_IPV6_GOOGLE_ACCESS_BIDIRECTIONAL" =>
      .privateIpv6GoogleAccessBidirectional,
    _ => throw ArgumentError(
      'Unknown NetworkConfigPrivateIpv6GoogleAccessContainerV1beta1 value: $value',
    ),
  };
}
