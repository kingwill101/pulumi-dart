// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_privatedns_get_resolver_dns_forwarding_ruleset_get_resolver_dns_forwarding_ruleset_args_doc}
/// Arguments for getResolverDnsForwardingRuleset.
/// {@endtemplate}
/// {@macro pulumi_privatedns_get_resolver_dns_forwarding_ruleset_get_resolver_dns_forwarding_ruleset_args_doc}
class const GetResolverDnsForwardingRulesetArgs({
  /// Name of the existing Private DNS Resolver Dns Forwarding Ruleset.
  required final pulumi.Input<String> name,

  /// Name of the Resource Group where the Private DNS Resolver Dns Forwarding Ruleset exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
