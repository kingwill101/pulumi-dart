import 'package:pulumi/pulumi.dart' as pulumi;

/// The stack type for the subnet. If set to IPV4_ONLY, new VMs in the subnet are assigned IPv4 addresses only. If set to IPV4_IPV6, new VMs in the subnet can be assigned both IPv4 and IPv6 addresses. If not specified, IPV4_ONLY is used. This field can be both set at resource creation time and updated using patch.
enum SubnetworkStackTypeComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ipv4Ipv6("IPV4_IPV6"),
  ipv4Only("IPV4_ONLY");

  static SubnetworkStackTypeComputeBeta fromValue(String value) =>
      switch (value) {
        "IPV4_IPV6" => .ipv4Ipv6,
        "IPV4_ONLY" => .ipv4Only,
        _ => throw ArgumentError(
          'Unknown SubnetworkStackTypeComputeBeta value: $value',
        ),
      };
}
