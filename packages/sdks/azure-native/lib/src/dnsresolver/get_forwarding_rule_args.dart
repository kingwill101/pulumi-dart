// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dnsresolver_get_forwarding_rule_args_doc}
/// Arguments for getForwardingRule.
/// {@endtemplate}
/// {@macro pulumi_dnsresolver_get_forwarding_rule_args_doc}
class const GetForwardingRuleArgs({
  /// The name of the DNS forwarding ruleset.
  required final pulumi.Input<String> dnsForwardingRulesetName,

  /// The name of the forwarding rule.
  required final pulumi.Input<String> forwardingRuleName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsForwardingRulesetName': dnsForwardingRulesetName,
      'forwardingRuleName': forwardingRuleName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsForwardingRulesetName: pulumi.decodeInput(
        map['dnsForwardingRulesetName'],
        pulumi.decodeString,
      ),
      forwardingRuleName: pulumi.decodeInput(
        map['forwardingRuleName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
