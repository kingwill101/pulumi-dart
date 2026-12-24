// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallRule({
  /// Description of the firewall rule
  final pulumi.Input<String?>? description,

  /// List of IPs or CIDRs that are allowed within this Firewall Rule (when `direction`
  /// is `out`)
  final pulumi.Input<List<String>?>? destinationIps,

  /// Direction of the Firewall Rule. `in`
  required final pulumi.Input<String> direction,

  /// Port of the Firewall Rule. Required when `protocol` is `tcp` or `udp`. You can use `any`
  /// to allow all ports for the specific protocol. Port ranges are also possible: `80-85` allows all ports between 80 and 85.
  final pulumi.Input<String?>? port,

  /// Protocol of the Firewall Rule. `tcp`, `icmp`, `udp`, `gre`, `esp`
  required final pulumi.Input<String> protocol,

  /// List of IPs or CIDRs that are allowed within this Firewall Rule (when `direction`
  /// is `in`)
  final pulumi.Input<List<String>?>? sourceIps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'destinationIps': ?destinationIps,
      'direction': direction,
      'port': ?port,
      'protocol': protocol,
      'sourceIps': ?sourceIps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinationIps: pulumi.decodeOptionalInput(
        map['destinationIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      sourceIps: pulumi.decodeOptionalInput(
        map['sourceIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
