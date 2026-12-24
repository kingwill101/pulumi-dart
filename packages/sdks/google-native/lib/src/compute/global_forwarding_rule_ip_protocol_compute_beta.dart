import 'package:pulumi/pulumi.dart' as pulumi;

/// The IP protocol to which this rule applies. For protocol forwarding, valid options are TCP, UDP, ESP, AH, SCTP, ICMP and L3_DEFAULT. The valid IP protocols are different for different load balancing products as described in [Load balancing features](https://cloud.google.com/load-balancing/docs/features#protocols_from_the_load_balancer_to_the_backends).
enum GlobalForwardingRuleIpProtocolComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ah("AH"),
  esp("ESP"),
  icmp("ICMP"),
  l3Default("L3_DEFAULT"),
  sctp("SCTP"),
  tcp("TCP"),
  udp("UDP");

  static GlobalForwardingRuleIpProtocolComputeBeta fromValue(String value) =>
      switch (value) {
        "AH" => .ah,
        "ESP" => .esp,
        "ICMP" => .icmp,
        "L3_DEFAULT" => .l3Default,
        "SCTP" => .sctp,
        "TCP" => .tcp,
        "UDP" => .udp,
        _ => throw ArgumentError(
          'Unknown GlobalForwardingRuleIpProtocolComputeBeta value: $value',
        ),
      };
}
