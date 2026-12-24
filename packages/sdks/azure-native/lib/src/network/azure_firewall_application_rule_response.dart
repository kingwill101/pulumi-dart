// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_firewall_application_rule_protocol_response.dart';

/// Properties of an application rule.
class const AzureFirewallApplicationRuleResponse({
  /// Description of the rule.
  final pulumi.Input<String?>? description,

  /// List of FQDN Tags for this rule.
  final pulumi.Input<List<String>?>? fqdnTags,

  /// Name of the application rule.
  final pulumi.Input<String?>? name,

  /// Array of ApplicationRuleProtocols.
  final pulumi.Input<List<AzureFirewallApplicationRuleProtocolResponse>?>?
  protocols,

  /// List of source IP addresses for this rule.
  final pulumi.Input<List<String>?>? sourceAddresses,

  /// List of source IpGroups for this rule.
  final pulumi.Input<List<String>?>? sourceIpGroups,

  /// List of FQDNs for this rule.
  final pulumi.Input<List<String>?>? targetFqdns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'fqdnTags': ?fqdnTags,
      'name': ?name,
      'protocols':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureFirewallApplicationRuleProtocolResponse>,
            List<Map<String, dynamic>>
          >(
            protocols,
            (value) =>
                pulumi.Input.encodeList<
                  AzureFirewallApplicationRuleProtocolResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      fqdnTags: pulumi.decodeOptionalInput(
        map['fqdnTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protocols: pulumi.decodeOptionalInput(
        map['protocols'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureFirewallApplicationRuleProtocolResponse.fromMap,
        ),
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
