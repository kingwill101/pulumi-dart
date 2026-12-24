// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Intrusion detection bypass traffic specification.
class const FirewallPolicyIntrusionDetectionBypassTrafficSpecificationsResponse({
  /// Description of the bypass traffic rule.
  final pulumi.Input<String?>? description,

  /// List of destination IP addresses or ranges for this rule.
  final pulumi.Input<List<String>?>? destinationAddresses,

  /// List of destination IpGroups for this rule.
  final pulumi.Input<List<String>?>? destinationIpGroups,

  /// List of destination ports or ranges.
  final pulumi.Input<List<String>?>? destinationPorts,

  /// Name of the bypass traffic rule.
  final pulumi.Input<String?>? name,

  /// The rule bypass protocol.
  final pulumi.Input<String?>? protocol,

  /// List of source IP addresses or ranges for this rule.
  final pulumi.Input<List<String>?>? sourceAddresses,

  /// List of source IpGroups for this rule.
  final pulumi.Input<List<String>?>? sourceIpGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'destinationAddresses': ?destinationAddresses,
      'destinationIpGroups': ?destinationIpGroups,
      'destinationPorts': ?destinationPorts,
      'name': ?name,
      'protocol': ?protocol,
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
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
