// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dnsresolver_get_private_resolver_virtual_network_link_args_doc}
/// Arguments for getPrivateResolverVirtualNetworkLink.
/// {@endtemplate}
/// {@macro pulumi_dnsresolver_get_private_resolver_virtual_network_link_args_doc}
class const GetPrivateResolverVirtualNetworkLinkArgs({
  /// The name of the DNS forwarding ruleset.
  required final pulumi.Input<String> dnsForwardingRulesetName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the virtual network link.
  required final pulumi.Input<String> virtualNetworkLinkName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsForwardingRulesetName': dnsForwardingRulesetName,
      'resourceGroupName': resourceGroupName,
      'virtualNetworkLinkName': virtualNetworkLinkName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsForwardingRulesetName: pulumi.decodeInput(
        map['dnsForwardingRulesetName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualNetworkLinkName: pulumi.decodeInput(
        map['virtualNetworkLinkName'],
        pulumi.decodeString,
      ),
    );
  }
}
