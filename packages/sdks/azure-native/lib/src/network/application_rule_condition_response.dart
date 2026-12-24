// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_rule_condition_application_protocol_response.dart';

/// Rule condition of type application.
class const ApplicationRuleConditionResponse({
  /// Description of the rule condition.
  final pulumi.Input<String?>? description,

  /// List of destination IP addresses or Service Tags.
  final pulumi.Input<List<String>?>? destinationAddresses,

  /// List of FQDN Tags for this rule condition.
  final pulumi.Input<List<String>?>? fqdnTags,

  /// Name of the rule condition.
  final pulumi.Input<String?>? name,

  /// Array of Application Protocols.
  final pulumi.Input<
    List<FirewallPolicyRuleConditionApplicationProtocolResponse>?
  >?
  protocols,

  /// Rule Condition Type.
  /// Expected value is 'ApplicationRuleCondition'.
  required final pulumi.Input<String> ruleConditionType,

  /// List of source IP addresses for this rule.
  final pulumi.Input<List<String>?>? sourceAddresses,

  /// List of source IpGroups for this rule.
  final pulumi.Input<List<String>?>? sourceIpGroups,

  /// List of FQDNs for this rule condition.
  final pulumi.Input<List<String>?>? targetFqdns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'destinationAddresses': ?destinationAddresses,
      'fqdnTags': ?fqdnTags,
      'name': ?name,
      'protocols':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyRuleConditionApplicationProtocolResponse>,
            List<Map<String, dynamic>>
          >(
            protocols,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyRuleConditionApplicationProtocolResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ruleConditionType': ruleConditionType,
      'sourceAddresses': ?sourceAddresses,
      'sourceIpGroups': ?sourceIpGroups,
      'targetFqdns': ?targetFqdns,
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
      fqdnTags: pulumi.decodeOptionalInput(
        map['fqdnTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protocols: pulumi.decodeOptionalInput(
        map['protocols'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyRuleConditionApplicationProtocolResponse.fromMap,
        ),
      ),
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
      targetFqdns: pulumi.decodeOptionalInput(
        map['targetFqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
