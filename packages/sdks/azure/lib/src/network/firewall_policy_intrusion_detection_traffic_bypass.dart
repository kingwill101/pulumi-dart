// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallPolicyIntrusionDetectionTrafficBypass({
  /// The description for this bypass traffic setting.
  final pulumi.Input<String?>? description,

  /// Specifies a list of destination IP addresses that shall be bypassed by intrusion detection.
  final pulumi.Input<List<String>?>? destinationAddresses,

  /// Specifies a list of destination IP groups that shall be bypassed by intrusion detection.
  final pulumi.Input<List<String>?>? destinationIpGroups,

  /// Specifies a list of destination IP ports that shall be bypassed by intrusion detection.
  final pulumi.Input<List<String>?>? destinationPorts,

  /// The name which should be used for this bypass traffic setting.
  required final pulumi.Input<String> name,

  /// The protocols any of `ANY`, `TCP`, `ICMP`, `UDP` that shall be bypassed by intrusion detection.
  required final pulumi.Input<String> protocol,

  /// Specifies a list of source addresses that shall be bypassed by intrusion detection.
  final pulumi.Input<List<String>?>? sourceAddresses,

  /// Specifies a list of source IP groups that shall be bypassed by intrusion detection.
  final pulumi.Input<List<String>?>? sourceIpGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'destinationAddresses': ?destinationAddresses,
      'destinationIpGroups': ?destinationIpGroups,
      'destinationPorts': ?destinationPorts,
      'name': name,
      'protocol': protocol,
      'sourceAddresses': ?sourceAddresses,
      'sourceIpGroups': ?sourceIpGroups,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinationAddresses: pulumi.decodeOptionalInput(
        map['destinationAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationIpGroups: pulumi.decodeOptionalInput(
        map['destinationIpGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationPorts: pulumi.decodeOptionalInput(
        map['destinationPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      sourceAddresses: pulumi.decodeOptionalInput(
        map['sourceAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceIpGroups: pulumi.decodeOptionalInput(
        map['sourceIpGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
