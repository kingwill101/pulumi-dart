// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_resolver_firewall_rules_firewall_rule.dart';

/// Result data returned by getResolverFirewallRules.
class const GetResolverFirewallRulesResult({
  /// The action that DNS Firewall should take on a DNS query when it matches one of the domains in the rule's domain list, or a threat in a DNS Firewall Advanced rule.
  final String? action,

  /// The unique identifier of the firewall rule group.
  final String? firewallRuleGroupId,

  /// List with information about the firewall rules. See details below.
  final List<GetResolverFirewallRulesFirewallRule>? firewallRules,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The priority of the rule in the rule group.
  final int? priority,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'firewallRuleGroupId': ?firewallRuleGroupId,
      'firewallRules': ?switch (firewallRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetResolverFirewallRulesFirewallRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'priority': ?priority,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptional(map['action'], pulumi.decodeString),
      firewallRuleGroupId: pulumi.decodeOptional(
        map['firewallRuleGroupId'],
        pulumi.decodeString,
      ),
      firewallRules: pulumi.decodeOptional(
        map['firewallRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResolverFirewallRulesFirewallRule.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
