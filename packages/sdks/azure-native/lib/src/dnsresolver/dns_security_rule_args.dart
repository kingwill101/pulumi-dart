// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dns_security_rule_action.dart';
import 'sub_resource.dart';

/// {@template pulumi_dnsresolver_dns_security_rule_args_doc}
/// The set of arguments for DnsSecurityRule.
/// {@endtemplate}
/// {@macro pulumi_dnsresolver_dns_security_rule_args_doc}
class const DnsSecurityRuleArgs({
  /// The action to take on DNS requests that match the DNS security rule.
  required final pulumi.Input<DnsSecurityRuleAction> action,

  /// DNS resolver policy domains lists that the DNS security rule applies to.
  required final pulumi.Input<List<SubResource>> dnsResolverDomainLists,

  /// The name of the DNS resolver policy.
  required final pulumi.Input<String> dnsResolverPolicyName,

  /// The name of the DNS security rule.
  final pulumi.Input<String?>? dnsSecurityRuleName,

  /// The state of DNS security rule.
  final pulumi.Input<dynamic>? dnsSecurityRuleState,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The priority of the DNS security rule.
  required final pulumi.Input<int> priority,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            DnsSecurityRuleAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'dnsResolverDomainLists':
          pulumi.Input.mapInputValue<
            List<SubResource>,
            List<Map<String, dynamic>>
          >(
            dnsResolverDomainLists,
            (value) =>
                pulumi.Input.encodeList<SubResource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'dnsResolverPolicyName': dnsResolverPolicyName,
      'dnsSecurityRuleName': ?dnsSecurityRuleName,
      'dnsSecurityRuleState': ?dnsSecurityRuleState,
      'location': ?location,
      'priority': priority,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        DnsSecurityRuleAction.fromMap,
      ),
      dnsResolverDomainLists: pulumi.decodeInput(
        map['dnsResolverDomainLists'],
        (value) => pulumi.decodeObjectList(value, SubResource.fromMap),
      ),
      dnsResolverPolicyName: pulumi.decodeInput(
        map['dnsResolverPolicyName'],
        pulumi.decodeString,
      ),
      dnsSecurityRuleName: pulumi.decodeOptionalInput(
        map['dnsSecurityRuleName'],
        pulumi.decodeString,
      ),
      dnsSecurityRuleState: pulumi.decodeOptionalInput(
        map['dnsSecurityRuleState'],
        (value) => value,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
