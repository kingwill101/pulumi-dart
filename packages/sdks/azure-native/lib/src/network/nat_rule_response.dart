// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Rule of type nat.
class const NatRuleResponse({
  /// Description of the rule.
  final pulumi.Input<String?>? description,

  /// List of destination IP addresses or Service Tags.
  final pulumi.Input<List<String>?>? destinationAddresses,

  /// List of destination ports.
  final pulumi.Input<List<String>?>? destinationPorts,

  /// Array of FirewallPolicyRuleNetworkProtocols.
  final pulumi.Input<List<String>?>? ipProtocols,

  /// Name of the rule.
  final pulumi.Input<String?>? name,

  /// Rule Type.
  /// Expected value is 'NatRule'.
  required final pulumi.Input<String> ruleType,

  /// List of source IP addresses for this rule.
  final pulumi.Input<List<String>?>? sourceAddresses,

  /// List of source IpGroups for this rule.
  final pulumi.Input<List<String>?>? sourceIpGroups,

  /// The translated address for this NAT rule.
  final pulumi.Input<String?>? translatedAddress,

  /// The translated FQDN for this NAT rule.
  final pulumi.Input<String?>? translatedFqdn,

  /// The translated port for this NAT rule.
  final pulumi.Input<String?>? translatedPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'destinationAddresses': ?destinationAddresses,
      'destinationPorts': ?destinationPorts,
      'ipProtocols': ?ipProtocols,
      'name': ?name,
      'ruleType': ruleType,
      'sourceAddresses': ?sourceAddresses,
      'sourceIpGroups': ?sourceIpGroups,
      'translatedAddress': ?translatedAddress,
      'translatedFqdn': ?translatedFqdn,
      'translatedPort': ?translatedPort,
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
      destinationPorts: pulumi.decodeOptionalInput(
        map['destinationPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipProtocols: pulumi.decodeOptionalInput(
        map['ipProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ruleType: pulumi.decodeInput(map['ruleType'], pulumi.decodeString),
      sourceAddresses: pulumi.decodeOptionalInput(
        map['sourceAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceIpGroups: pulumi.decodeOptionalInput(
        map['sourceIpGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      translatedAddress: pulumi.decodeOptionalInput(
        map['translatedAddress'],
        pulumi.decodeString,
      ),
      translatedFqdn: pulumi.decodeOptionalInput(
        map['translatedFqdn'],
        pulumi.decodeString,
      ),
      translatedPort: pulumi.decodeOptionalInput(
        map['translatedPort'],
        pulumi.decodeString,
      ),
    );
  }
}
