// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_resolver_firewall_rule_group_association_resolver_firewall_rule_group_association_args_doc}
/// The set of arguments for ResolverFirewallRuleGroupAssociation.
/// {@endtemplate}
/// {@macro pulumi_route53_resolver_firewall_rule_group_association_resolver_firewall_rule_group_association_args_doc}
class const ResolverFirewallRuleGroupAssociationArgs({
  /// The unique identifier of the firewall rule group.
  required final pulumi.Input<String> firewallRuleGroupId,

  /// If enabled, this setting disallows modification or removal of the association, to help prevent against accidentally altering DNS firewall protections. Valid values: `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? mutationProtection,

  /// A name that lets you identify the rule group association, to manage and use it.
  final pulumi.Input<String?>? name,

  /// The setting that determines the processing order of the rule group among the rule groups that you associate with the specified VPC. DNS Firewall filters VPC traffic starting from the rule group with the lowest numeric priority setting.
  required final pulumi.Input<int> priority,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The unique identifier of the VPC that you want to associate with the rule group.
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallRuleGroupId': firewallRuleGroupId,
      'mutationProtection': ?mutationProtection,
      'name': ?name,
      'priority': priority,
      'region': ?region,
      'tags': ?tags,
      'vpcId': vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallRuleGroupId: pulumi.decodeInput(
        map['firewallRuleGroupId'],
        pulumi.decodeString,
      ),
      mutationProtection: pulumi.decodeOptionalInput(
        map['mutationProtection'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
