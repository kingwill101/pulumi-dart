// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Rule condition of type network.
class const NetworkRuleConditionResponse({
  /// Description of the rule condition.
  final pulumi.Input<String?>? description,

  /// List of destination IP addresses or Service Tags.
  final pulumi.Input<List<String>?>? destinationAddresses,

  /// List of destination IpGroups for this rule.
  final pulumi.Input<List<String>?>? destinationIpGroups,

  /// List of destination ports.
  final pulumi.Input<List<String>?>? destinationPorts,

  /// Array of FirewallPolicyRuleConditionNetworkProtocols.
  final pulumi.Input<List<String>?>? ipProtocols,

  /// Name of the rule condition.
  final pulumi.Input<String?>? name,

  /// Rule Condition Type.
  /// Expected value is 'NetworkRuleCondition'.
  required final pulumi.Input<String> ruleConditionType,

  /// List of source IP addresses for this rule.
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
      'ipProtocols': ?ipProtocols,
      'name': ?name,
      'ruleConditionType': ruleConditionType,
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
      ipProtocols: pulumi.decodeOptionalInput(
        map['ipProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ruleConditionType: pulumi.decodeInput(
        map['ruleConditionType'],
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
