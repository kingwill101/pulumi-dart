// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_http_header_to_insert_response.dart';
import 'firewall_policy_rule_application_protocol_response.dart';

/// Rule of type application.
class const ApplicationRuleResponse({
  /// Description of the rule.
  final pulumi.Input<String?>? description,

  /// List of destination IP addresses or Service Tags.
  final pulumi.Input<List<String>?>? destinationAddresses,

  /// List of FQDN Tags for this rule.
  final pulumi.Input<List<String>?>? fqdnTags,

  /// List of HTTP/S headers to insert.
  final pulumi.Input<List<FirewallPolicyHttpHeaderToInsertResponse>?>?
  httpHeadersToInsert,

  /// Name of the rule.
  final pulumi.Input<String?>? name,

  /// Array of Application Protocols.
  final pulumi.Input<List<FirewallPolicyRuleApplicationProtocolResponse>?>?
  protocols,

  /// Rule Type.
  /// Expected value is 'ApplicationRule'.
  required final pulumi.Input<String> ruleType,

  /// List of source IP addresses for this rule.
  final pulumi.Input<List<String>?>? sourceAddresses,

  /// List of source IpGroups for this rule.
  final pulumi.Input<List<String>?>? sourceIpGroups,

  /// List of FQDNs for this rule.
  final pulumi.Input<List<String>?>? targetFqdns,

  /// List of Urls for this rule condition.
  final pulumi.Input<List<String>?>? targetUrls,

  /// Terminate TLS connections for this rule.
  final pulumi.Input<bool?>? terminateTLS,

  /// List of destination azure web categories.
  final pulumi.Input<List<String>?>? webCategories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'destinationAddresses': ?destinationAddresses,
      'fqdnTags': ?fqdnTags,
      'httpHeadersToInsert':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyHttpHeaderToInsertResponse>,
            List<Map<String, dynamic>>
          >(
            httpHeadersToInsert,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyHttpHeaderToInsertResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'protocols':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyRuleApplicationProtocolResponse>,
            List<Map<String, dynamic>>
          >(
            protocols,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyRuleApplicationProtocolResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ruleType': ruleType,
      'sourceAddresses': ?sourceAddresses,
      'sourceIpGroups': ?sourceIpGroups,
      'targetFqdns': ?targetFqdns,
      'targetUrls': ?targetUrls,
      'terminateTLS': ?terminateTLS,
      'webCategories': ?webCategories,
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
      httpHeadersToInsert: pulumi.decodeOptionalInput(
        map['httpHeadersToInsert'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyHttpHeaderToInsertResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protocols: pulumi.decodeOptionalInput(
        map['protocols'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyRuleApplicationProtocolResponse.fromMap,
        ),
      ),
      ruleType: pulumi.decodeInput(map['ruleType'], pulumi.decodeString),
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
      targetUrls: pulumi.decodeOptionalInput(
        map['targetUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      terminateTLS: pulumi.decodeOptionalInput(
        map['terminateTLS'],
        pulumi.decodeBool,
      ),
      webCategories: pulumi.decodeOptionalInput(
        map['webCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
