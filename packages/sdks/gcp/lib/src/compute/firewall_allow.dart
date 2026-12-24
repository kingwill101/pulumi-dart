// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallAllow({
  /// An optional list of ports to which this rule applies. This field
  /// is only applicable for UDP or TCP protocol. Each entry must be
  /// either an integer or a range. If not specified, this rule
  /// applies to connections through any port.
  /// Example inputs include: [22], [80, 443], and
  /// ["12345-12349"].
  final pulumi.Input<List<String>?>? ports,

  /// The IP protocol to which this rule applies. The protocol type is
  /// required when creating a firewall rule. This value can either be
  /// one of the following well known protocol strings (tcp, udp,
  /// icmp, esp, ah, sctp, ipip, all), or the IP protocol number.
  required final pulumi.Input<String> protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ports': ?ports, 'protocol': protocol};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ports: pulumi.decodeOptionalInput(
        map['ports'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
    );
  }
}
