// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_dns_server.dart';

/// {@template pulumi_dnsresolver_forwarding_rule_args_doc}
/// The set of arguments for ForwardingRule.
/// {@endtemplate}
/// {@macro pulumi_dnsresolver_forwarding_rule_args_doc}
class const ForwardingRuleArgs({
  /// The name of the DNS forwarding ruleset.
  required final pulumi.Input<String> dnsForwardingRulesetName,

  /// The domain name for the forwarding rule.
  required final pulumi.Input<String> domainName,

  /// The name of the forwarding rule.
  final pulumi.Input<String?>? forwardingRuleName,

  /// The state of forwarding rule.
  final pulumi.Input<dynamic>? forwardingRuleState,

  /// Metadata attached to the forwarding rule.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// DNS servers to forward the DNS query to.
  required final pulumi.Input<List<TargetDnsServer>> targetDnsServers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsForwardingRulesetName': dnsForwardingRulesetName,
      'domainName': domainName,
      'forwardingRuleName': ?forwardingRuleName,
      'forwardingRuleState': ?forwardingRuleState,
      'metadata': ?metadata,
      'resourceGroupName': resourceGroupName,
      'targetDnsServers':
          pulumi.Input.mapInputValue<
            List<TargetDnsServer>,
            List<Map<String, dynamic>>
          >(
            targetDnsServers,
            (value) =>
                pulumi.Input.encodeList<TargetDnsServer, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsForwardingRulesetName: pulumi.decodeInput(
        map['dnsForwardingRulesetName'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      forwardingRuleName: pulumi.decodeOptionalInput(
        map['forwardingRuleName'],
        pulumi.decodeString,
      ),
      forwardingRuleState: pulumi.decodeOptionalInput(
        map['forwardingRuleState'],
        (value) => value,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      targetDnsServers: pulumi.decodeInput(
        map['targetDnsServers'],
        (value) => pulumi.decodeObjectList(value, TargetDnsServer.fromMap),
      ),
    );
  }
}
