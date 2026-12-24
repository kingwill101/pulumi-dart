// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleGroupRuleGroupRulesSourceStatefulRuleHeader({
  /// Destination IP address or address range to inspect for, in CIDR notation. To match with any address, specify `ANY`.
  required final pulumi.Input<String> destination,

  /// Destination port to inspect for. To match with any address, specify `ANY`.
  required final pulumi.Input<String> destinationPort,

  /// Direction of traffic flow to inspect. Valid values: `ANY` or `FORWARD`.
  required final pulumi.Input<String> direction,

  /// Protocol to inspect. Valid values: `IP`, `TCP`, `UDP`, `ICMP`, `HTTP`, `FTP`, `TLS`, `SMB`, `DNS`, `DCERPC`, `SSH`, `SMTP`, `IMAP`, `MSN`, `KRB5`, `IKEV2`, `TFTP`, `NTP`, `DHCP`.
  required final pulumi.Input<String> protocol,

  /// Source IP address or address range for, in CIDR notation. To match with any address, specify `ANY`.
  required final pulumi.Input<String> source,

  /// Source port to inspect for. To match with any address, specify `ANY`.
  required final pulumi.Input<String> sourcePort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination': destination,
      'destinationPort': destinationPort,
      'direction': direction,
      'protocol': protocol,
      'source': source,
      'sourcePort': sourcePort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeInput(map['destination'], pulumi.decodeString),
      destinationPort: pulumi.decodeInput(
        map['destinationPort'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      sourcePort: pulumi.decodeInput(map['sourcePort'], pulumi.decodeString),
    );
  }
}
