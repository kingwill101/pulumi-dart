import 'package:pulumi/pulumi.dart' as pulumi;

/// The base relative to which 'offset' is measured. Possible values are: - IPV4: Points to the beginning of the IPv4 header. - IPV6: Points to the beginning of the IPv6 header. - TCP: Points to the beginning of the TCP header, skipping over any IPv4 options or IPv6 extension headers. Not present for non-first fragments. - UDP: Points to the beginning of the UDP header, skipping over any IPv4 options or IPv6 extension headers. Not present for non-first fragments. required
enum SecurityPolicyUserDefinedFieldBaseComputeV1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  ipv4("IPV4"),
  ipv6("IPV6"),
  tcp("TCP"),
  udp("UDP");

  static SecurityPolicyUserDefinedFieldBaseComputeV1 fromValue(String value) =>
      switch (value) {
        "IPV4" => .ipv4,
        "IPV6" => .ipv6,
        "TCP" => .tcp,
        "UDP" => .udp,
        _ => throw ArgumentError(
          'Unknown SecurityPolicyUserDefinedFieldBaseComputeV1 value: $value',
        ),
      };
}
