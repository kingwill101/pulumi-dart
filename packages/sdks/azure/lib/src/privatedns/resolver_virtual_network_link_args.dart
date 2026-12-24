// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_privatedns_resolver_virtual_network_link_resolver_virtual_network_link_args_doc}
/// The set of arguments for ResolverVirtualNetworkLink.
/// {@endtemplate}
/// {@macro pulumi_privatedns_resolver_virtual_network_link_resolver_virtual_network_link_args_doc}
class const ResolverVirtualNetworkLinkArgs({
  /// Specifies the ID of the Private DNS Resolver DNS Forwarding Ruleset. Changing this forces a new Private DNS Resolver Virtual Network Link to be created.
  required final pulumi.Input<String> dnsForwardingRulesetId,

  /// Metadata attached to the Private DNS Resolver Virtual Network Link.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// Specifies the name which should be used for this Private DNS Resolver Virtual Network Link. Changing this forces a new Private DNS Resolver Virtual Network Link to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Virtual Network that is linked to the Private DNS Resolver Virtual Network Link. Changing this forces a new resource to be created.
  required final pulumi.Input<String> virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsForwardingRulesetId': dnsForwardingRulesetId,
      'metadata': ?metadata,
      'name': ?name,
      'virtualNetworkId': virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsForwardingRulesetId: pulumi.decodeInput(
        map['dnsForwardingRulesetId'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      virtualNetworkId: pulumi.decodeInput(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
