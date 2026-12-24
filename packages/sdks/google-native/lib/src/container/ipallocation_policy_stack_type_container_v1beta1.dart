import 'package:pulumi/pulumi.dart' as pulumi;

/// IP stack type
enum IPAllocationPolicyStackTypeContainerV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  stackTypeUnspecified("STACK_TYPE_UNSPECIFIED"),
  ipv4("IPV4"),
  ipv4Ipv6("IPV4_IPV6");

  static IPAllocationPolicyStackTypeContainerV1beta1 fromValue(String value) =>
      switch (value) {
        "STACK_TYPE_UNSPECIFIED" => .stackTypeUnspecified,
        "IPV4" => .ipv4,
        "IPV4_IPV6" => .ipv4Ipv6,
        _ => throw ArgumentError(
          'Unknown IPAllocationPolicyStackTypeContainerV1beta1 value: $value',
        ),
      };
}
