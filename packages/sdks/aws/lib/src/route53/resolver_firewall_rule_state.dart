// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ResolverFirewallRule resources.
class const ResolverFirewallRuleState({
  /// The action that DNS Firewall should take on a DNS query when it matches one of the domains in the rule's domain list, or a threat in a DNS Firewall Advanced rule. Valid values: `ALLOW`, `BLOCK`, `ALERT`. Note: `ALLOW` is not valid for DNS Firewall Advanced rules.
  final pulumi.Input<String?>? action,

  /// The DNS record's type. This determines the format of the record value that you provided in BlockOverrideDomain. Value values: `CNAME`.
  final pulumi.Input<String?>? blockOverrideDnsType,

  /// The custom DNS record to send back in response to the query.
  final pulumi.Input<String?>? blockOverrideDomain,

  /// The recommended amount of time, in seconds, for the DNS resolver or web browser to cache the provided override record. Minimum value of 0. Maximum value of 604800.
  final pulumi.Input<int?>? blockOverrideTtl,

  /// The way that you want DNS Firewall to block the request. Valid values: `NODATA`, `NXDOMAIN`, `OVERRIDE`.
  final pulumi.Input<String?>? blockResponse,

  /// The confidence threshold for DNS Firewall Advanced rules. You must provide this value when creating a DNS Firewall Advanced rule. Valid values: `LOW`, `MEDIUM`, `HIGH`. Conflicts with `firewallDomainListId`.
  final pulumi.Input<String?>? confidenceThreshold,

  /// The type of DNS Firewall Advanced rule. You must provide this value when creating a DNS Firewall Advanced rule. Valid values: `DGA`, `DICTIONARY_DGA`, `DNS_TUNNELING`. Conflicts with `firewallDomainListId`.
  final pulumi.Input<String?>? dnsThreatProtection,

  /// The ID of the domain list that you want to use in the rule. Required for standard rules. Conflicts with `dnsThreatProtection` and `confidenceThreshold`.
  final pulumi.Input<String?>? firewallDomainListId,

  /// Evaluate DNS redirection in the DNS redirection chain, such as CNAME, DNAME, ot ALIAS. Valid values are `INSPECT_REDIRECTION_DOMAIN` and `TRUST_REDIRECTION_DOMAIN`. Default value is `INSPECT_REDIRECTION_DOMAIN`.
  final pulumi.Input<String?>? firewallDomainRedirectionAction,

  /// The unique identifier of the firewall rule group where you want to create the rule.
  final pulumi.Input<String?>? firewallRuleGroupId,

  /// The ID of the DNS Firewall Advanced rule. Only set for DNS Firewall Advanced rules.
  final pulumi.Input<String?>? firewallThreatProtectionId,

  /// A name that lets you identify the rule, to manage and use it.
  final pulumi.Input<String?>? name,

  /// The setting that determines the processing order of the rule in the rule group. DNS Firewall processes the rules in a rule group by order of priority, starting from the lowest setting.
  final pulumi.Input<int?>? priority,

  /// The query type you want the rule to evaluate. Additional details can be found [here](https://en.wikipedia.org/wiki/List_of_DNS_record_types)
  final pulumi.Input<String?>? qType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'blockOverrideDnsType': ?blockOverrideDnsType,
      'blockOverrideDomain': ?blockOverrideDomain,
      'blockOverrideTtl': ?blockOverrideTtl,
      'blockResponse': ?blockResponse,
      'confidenceThreshold': ?confidenceThreshold,
      'dnsThreatProtection': ?dnsThreatProtection,
      'firewallDomainListId': ?firewallDomainListId,
      'firewallDomainRedirectionAction': ?firewallDomainRedirectionAction,
      'firewallRuleGroupId': ?firewallRuleGroupId,
      'firewallThreatProtectionId': ?firewallThreatProtectionId,
      'name': ?name,
      'priority': ?priority,
      'qType': ?qType,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      blockOverrideDnsType: pulumi.decodeOptionalInput(
        map['blockOverrideDnsType'],
        pulumi.decodeString,
      ),
      blockOverrideDomain: pulumi.decodeOptionalInput(
        map['blockOverrideDomain'],
        pulumi.decodeString,
      ),
      blockOverrideTtl: pulumi.decodeOptionalInput(
        map['blockOverrideTtl'],
        pulumi.decodeInt,
      ),
      blockResponse: pulumi.decodeOptionalInput(
        map['blockResponse'],
        pulumi.decodeString,
      ),
      confidenceThreshold: pulumi.decodeOptionalInput(
        map['confidenceThreshold'],
        pulumi.decodeString,
      ),
      dnsThreatProtection: pulumi.decodeOptionalInput(
        map['dnsThreatProtection'],
        pulumi.decodeString,
      ),
      firewallDomainListId: pulumi.decodeOptionalInput(
        map['firewallDomainListId'],
        pulumi.decodeString,
      ),
      firewallDomainRedirectionAction: pulumi.decodeOptionalInput(
        map['firewallDomainRedirectionAction'],
        pulumi.decodeString,
      ),
      firewallRuleGroupId: pulumi.decodeOptionalInput(
        map['firewallRuleGroupId'],
        pulumi.decodeString,
      ),
      firewallThreatProtectionId: pulumi.decodeOptionalInput(
        map['firewallThreatProtectionId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      qType: pulumi.decodeOptionalInput(map['qType'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
