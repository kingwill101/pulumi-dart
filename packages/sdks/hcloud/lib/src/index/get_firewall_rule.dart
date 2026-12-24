// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFirewallRule({
  /// (Optional, string) Description of the firewall rule
  final pulumi.Input<String?>? description,

  /// (Required, List) List of CIDRs that are allowed within this Firewall Rule (when `direction` is `out`)
  final pulumi.Input<List<String>?>? destinationIps,

  /// (Required, string) Direction of the Firewall Rule. `in`, `out`
  required final pulumi.Input<String> direction,

  /// (Required, string) Port of the Firewall Rule. Required when `protocol` is `tcp` or `udp`
  final pulumi.Input<String?>? port,

  /// (Required, string) Protocol of the Firewall Rule. `tcp`, `icmp`, `udp`, `gre`, `esp`
  final pulumi.Input<String?>? protocol,

  /// (Required, List) List of CIDRs that are allowed within this Firewall Rule (when `direction` is `in`)
  final pulumi.Input<List<String>?>? sourceIps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'destinationIps': ?destinationIps,
      'direction': direction,
      'port': ?port,
      'protocol': ?protocol,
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
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      sourceIps: pulumi.decodeOptionalInput(
        map['sourceIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
