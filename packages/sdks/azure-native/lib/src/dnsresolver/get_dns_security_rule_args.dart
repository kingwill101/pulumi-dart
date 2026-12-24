// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dnsresolver_get_dns_security_rule_args_doc}
/// Arguments for getDnsSecurityRule.
/// {@endtemplate}
/// {@macro pulumi_dnsresolver_get_dns_security_rule_args_doc}
class const GetDnsSecurityRuleArgs({
  /// The name of the DNS resolver policy.
  required final pulumi.Input<String> dnsResolverPolicyName,

  /// The name of the DNS security rule.
  required final pulumi.Input<String> dnsSecurityRuleName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsResolverPolicyName': dnsResolverPolicyName,
      'dnsSecurityRuleName': dnsSecurityRuleName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsResolverPolicyName: pulumi.decodeInput(
        map['dnsResolverPolicyName'],
        pulumi.decodeString,
      ),
      dnsSecurityRuleName: pulumi.decodeInput(
        map['dnsSecurityRuleName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
