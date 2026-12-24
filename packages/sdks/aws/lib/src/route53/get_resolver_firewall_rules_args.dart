// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_get_resolver_firewall_rules_get_resolver_firewall_rules_args_doc}
/// Arguments for getResolverFirewallRules.
/// {@endtemplate}
/// {@macro pulumi_route53_get_resolver_firewall_rules_get_resolver_firewall_rules_args_doc}
class const GetResolverFirewallRulesArgs({
  /// The action that DNS Firewall should take on a DNS query when it matches one of the domains in the rule's domain list.
  final pulumi.Input<String?>? action,

  /// The unique identifier of the firewall rule group that you want to retrieve the rules for.
  required final pulumi.Input<String> firewallRuleGroupId,

  /// The setting that determines the processing order of the rules in a rule group.
  final pulumi.Input<int?>? priority,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'firewallRuleGroupId': firewallRuleGroupId,
      'priority': ?priority,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      firewallRuleGroupId: pulumi.decodeInput(
        map['firewallRuleGroupId'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
