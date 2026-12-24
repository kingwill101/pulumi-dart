// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_privatedns_get_resolver_forwarding_rule_get_resolver_forwarding_rule_args_doc}
/// Arguments for getResolverForwardingRule.
/// {@endtemplate}
/// {@macro pulumi_privatedns_get_resolver_forwarding_rule_get_resolver_forwarding_rule_args_doc}
class const GetResolverForwardingRuleArgs({
  /// ID of the Private DNS Resolver Forwarding Ruleset.
  required final pulumi.Input<String> dnsForwardingRulesetId,

  /// Name of the Private DNS Resolver Forwarding Rule.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsForwardingRulesetId': dnsForwardingRulesetId,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsForwardingRulesetId: pulumi.decodeInput(
        map['dnsForwardingRulesetId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
