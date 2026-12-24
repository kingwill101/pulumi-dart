import 'package:pulumi/pulumi.dart' as pulumi;

/// The ipv6 access type (internal or external) when create_subnetwork is true
enum IPAllocationPolicyIpv6AccessTypeContainerV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  ipv6AccessTypeUnspecified("IPV6_ACCESS_TYPE_UNSPECIFIED"),
  internal("INTERNAL"),
  external("EXTERNAL");

  static IPAllocationPolicyIpv6AccessTypeContainerV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "IPV6_ACCESS_TYPE_UNSPECIFIED" => .ipv6AccessTypeUnspecified,
    "INTERNAL" => .internal,
    "EXTERNAL" => .external,
    _ => throw ArgumentError(
      'Unknown IPAllocationPolicyIpv6AccessTypeContainerV1beta1 value: $value',
    ),
  };
}
