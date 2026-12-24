// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetResolverFirewallRulesFirewallRule({
  /// The action that DNS Firewall should take on a DNS query when it matches one of the domains in the rule's domain list.
  required final pulumi.Input<String> action,

  /// The DNS record's type.
  required final pulumi.Input<String> blockOverrideDnsType,

  /// The custom DNS record to send back in response to the query.
  required final pulumi.Input<String> blockOverrideDomain,

  /// The recommended amount of time, in seconds, for the DNS resolver or web browser to cache the provided override record.
  required final pulumi.Input<int> blockOverrideTtl,

  /// The way that you want DNS Firewall to block the request.
  required final pulumi.Input<String> blockResponse,

  /// The confidence threshold for DNS Firewall Advanced rules.
  required final pulumi.Input<String> confidenceThreshold,

  /// The date and time that the rule was created, in Unix time format and Coordinated Universal Time (UTC).
  required final pulumi.Input<String> creationTime,

  /// A unique string defined by you to identify the request.
  required final pulumi.Input<String> creatorRequestId,

  /// The type of DNS Firewall Advanced rule.
  required final pulumi.Input<String> dnsThreatProtection,

  /// The ID of the domain list that's used in the rule.
  required final pulumi.Input<String> firewallDomainListId,

  /// How DNS Firewall evaluates DNS redirection in the DNS redirection chain.
  required final pulumi.Input<String> firewallDomainRedirectionAction,

  /// The unique identifier of the firewall rule group that you want to retrieve the rules for.
  required final pulumi.Input<String> firewallRuleGroupId,

  /// The ID of the DNS Firewall Advanced rule.
  required final pulumi.Input<String> firewallThreatProtectionId,

  /// The date and time that the rule was last modified, in Unix time format and Coordinated Universal Time (UTC).
  required final pulumi.Input<String> modificationTime,

  /// The name of the rule.
  required final pulumi.Input<String> name,

  /// The setting that determines the processing order of the rules in a rule group.
  required final pulumi.Input<int> priority,

  /// The DNS query type that the rule evaluates.
  required final pulumi.Input<String> qType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'blockOverrideDnsType': blockOverrideDnsType,
      'blockOverrideDomain': blockOverrideDomain,
      'blockOverrideTtl': blockOverrideTtl,
      'blockResponse': blockResponse,
      'confidenceThreshold': confidenceThreshold,
      'creationTime': creationTime,
      'creatorRequestId': creatorRequestId,
      'dnsThreatProtection': dnsThreatProtection,
      'firewallDomainListId': firewallDomainListId,
      'firewallDomainRedirectionAction': firewallDomainRedirectionAction,
      'firewallRuleGroupId': firewallRuleGroupId,
      'firewallThreatProtectionId': firewallThreatProtectionId,
      'modificationTime': modificationTime,
      'name': name,
      'priority': priority,
      'qType': qType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      blockOverrideDnsType: pulumi.decodeInput(
        map['blockOverrideDnsType'],
        pulumi.decodeString,
      ),
      blockOverrideDomain: pulumi.decodeInput(
        map['blockOverrideDomain'],
        pulumi.decodeString,
      ),
      blockOverrideTtl: pulumi.decodeInput(
        map['blockOverrideTtl'],
        pulumi.decodeInt,
      ),
      blockResponse: pulumi.decodeInput(
        map['blockResponse'],
        pulumi.decodeString,
      ),
      confidenceThreshold: pulumi.decodeInput(
        map['confidenceThreshold'],
        pulumi.decodeString,
      ),
      creationTime: pulumi.decodeInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      creatorRequestId: pulumi.decodeInput(
        map['creatorRequestId'],
        pulumi.decodeString,
      ),
      dnsThreatProtection: pulumi.decodeInput(
        map['dnsThreatProtection'],
        pulumi.decodeString,
      ),
      firewallDomainListId: pulumi.decodeInput(
        map['firewallDomainListId'],
        pulumi.decodeString,
      ),
      firewallDomainRedirectionAction: pulumi.decodeInput(
        map['firewallDomainRedirectionAction'],
        pulumi.decodeString,
      ),
      firewallRuleGroupId: pulumi.decodeInput(
        map['firewallRuleGroupId'],
        pulumi.decodeString,
      ),
      firewallThreatProtectionId: pulumi.decodeInput(
        map['firewallThreatProtectionId'],
        pulumi.decodeString,
      ),
      modificationTime: pulumi.decodeInput(
        map['modificationTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      qType: pulumi.decodeInput(map['qType'], pulumi.decodeString),
    );
  }
}
