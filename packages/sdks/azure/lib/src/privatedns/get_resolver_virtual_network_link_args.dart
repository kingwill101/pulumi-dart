// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_privatedns_get_resolver_virtual_network_link_get_resolver_virtual_network_link_args_doc}
/// Arguments for getResolverVirtualNetworkLink.
/// {@endtemplate}
/// {@macro pulumi_privatedns_get_resolver_virtual_network_link_get_resolver_virtual_network_link_args_doc}
class const GetResolverVirtualNetworkLinkArgs({
  /// ID of the Private DNS Resolver DNS Forwarding Ruleset.
  required final pulumi.Input<String> dnsForwardingRulesetId,

  /// Name of the Private DNS Resolver Virtual Network Link.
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
