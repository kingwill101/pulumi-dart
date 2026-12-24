// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallPolicyRuleCollectionGroupNetworkRuleCollectionRule({
  final pulumi.Input<String?>? description,
  final pulumi.Input<List<String>?>? destinationAddresses,
  final pulumi.Input<List<String>?>? destinationFqdns,

  /// Specifies a list of destination IP groups.
  final pulumi.Input<List<String>?>? destinationIpGroups,
  required final pulumi.Input<List<String>> destinationPorts,

  /// The name which should be used for this Firewall Policy Rule Collection Group. Changing this forces a new Firewall Policy Rule Collection Group to be created.
  required final pulumi.Input<String> name,
  required final pulumi.Input<List<String>> protocols,
  final pulumi.Input<List<String>?>? sourceAddresses,
  final pulumi.Input<List<String>?>? sourceIpGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'destinationAddresses': ?destinationAddresses,
      'destinationFqdns': ?destinationFqdns,
      'destinationIpGroups': ?destinationIpGroups,
      'destinationPorts': destinationPorts,
      'name': name,
      'protocols': protocols,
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
      destinationFqdns: pulumi.decodeOptionalInput(
        map['destinationFqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationIpGroups: pulumi.decodeOptionalInput(
        map['destinationIpGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationPorts: pulumi.decodeInput(
        map['destinationPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      protocols: pulumi.decodeInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
