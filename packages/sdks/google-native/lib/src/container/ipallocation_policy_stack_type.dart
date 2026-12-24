import 'package:pulumi/pulumi.dart' as pulumi;

/// The IP stack type of the cluster
enum IPAllocationPolicyStackType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stackTypeUnspecified("STACK_TYPE_UNSPECIFIED"),
  ipv4("IPV4"),
  ipv4Ipv6("IPV4_IPV6");

  static IPAllocationPolicyStackType fromValue(String value) => switch (value) {
    "STACK_TYPE_UNSPECIFIED" => .stackTypeUnspecified,
    "IPV4" => .ipv4,
    "IPV4_IPV6" => .ipv4Ipv6,
    _ => throw ArgumentError(
      'Unknown IPAllocationPolicyStackType value: $value',
    ),
  };
}
