// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_get_resolver_firewall_rule_group_get_resolver_firewall_rule_group_args_doc}
/// Arguments for getResolverFirewallRuleGroup.
/// {@endtemplate}
/// {@macro pulumi_route53_get_resolver_firewall_rule_group_get_resolver_firewall_rule_group_args_doc}
class const GetResolverFirewallRuleGroupArgs({
  /// The ID of the rule group.
  required final pulumi.Input<String> firewallRuleGroupId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallRuleGroupId': firewallRuleGroupId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallRuleGroupId: pulumi.decodeInput(
        map['firewallRuleGroupId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
