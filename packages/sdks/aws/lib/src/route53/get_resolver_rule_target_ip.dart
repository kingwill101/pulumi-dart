// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetResolverRuleTargetIp({
  /// IPv4 address that you want to forward DNS queries to.
  required final pulumi.Input<String> ip,

  /// IPv6 address that you want to forward DNS queries to.
  required final pulumi.Input<String> ipv6,

  /// Port at the IP address that you want to forward DNS queries to.
  required final pulumi.Input<int> port,

  /// Protocol for the target IP address. Valid values are `Do53` (DNS over port 53), `DoH` (DNS over HTTPS), and `DoH-FIPS` (DNS over HTTPS with FIPS).
  required final pulumi.Input<String> protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ip': ip,
      'ipv6': ipv6,
      'port': port,
      'protocol': protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ip: pulumi.decodeInput(map['ip'], pulumi.decodeString),
      ipv6: pulumi.decodeInput(map['ipv6'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
    );
  }
}
