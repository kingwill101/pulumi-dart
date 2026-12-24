// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dnsresolver_get_dns_resolver_policy_virtual_network_link_args_doc}
/// Arguments for getDnsResolverPolicyVirtualNetworkLink.
/// {@endtemplate}
/// {@macro pulumi_dnsresolver_get_dns_resolver_policy_virtual_network_link_args_doc}
class const GetDnsResolverPolicyVirtualNetworkLinkArgs({
  /// The name of the DNS resolver policy.
  required final pulumi.Input<String> dnsResolverPolicyName,

  /// The name of the DNS resolver policy virtual network link for the DNS resolver policy.
  required final pulumi.Input<String> dnsResolverPolicyVirtualNetworkLinkName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsResolverPolicyName': dnsResolverPolicyName,
      'dnsResolverPolicyVirtualNetworkLinkName':
          dnsResolverPolicyVirtualNetworkLinkName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsResolverPolicyName: pulumi.decodeInput(
        map['dnsResolverPolicyName'],
        pulumi.decodeString,
      ),
      dnsResolverPolicyVirtualNetworkLinkName: pulumi.decodeInput(
        map['dnsResolverPolicyVirtualNetworkLinkName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
