// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_get_resolver_firewall_rule_group_association_get_resolver_firewall_rule_group_association_args_doc}
/// Arguments for getResolverFirewallRuleGroupAssociation.
/// {@endtemplate}
/// {@macro pulumi_route53_get_resolver_firewall_rule_group_association_get_resolver_firewall_rule_group_association_args_doc}
class const GetResolverFirewallRuleGroupAssociationArgs({
  /// The identifier for the association.
  required final pulumi.Input<String> firewallRuleGroupAssociationId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallRuleGroupAssociationId': firewallRuleGroupAssociationId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallRuleGroupAssociationId: pulumi.decodeInput(
        map['firewallRuleGroupAssociationId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
