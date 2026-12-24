// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// {@template pulumi_dnsresolver_dns_resolver_policy_virtual_network_link_args_doc}
/// The set of arguments for DnsResolverPolicyVirtualNetworkLink.
/// {@endtemplate}
/// {@macro pulumi_dnsresolver_dns_resolver_policy_virtual_network_link_args_doc}
class const DnsResolverPolicyVirtualNetworkLinkArgs({
  /// The name of the DNS resolver policy.
  required final pulumi.Input<String> dnsResolverPolicyName,

  /// The name of the DNS resolver policy virtual network link for the DNS resolver policy.
  final pulumi.Input<String?>? dnsResolverPolicyVirtualNetworkLinkName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The reference to the virtual network. This cannot be changed after creation.
  required final pulumi.Input<SubResource> virtualNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsResolverPolicyName': dnsResolverPolicyName,
      'dnsResolverPolicyVirtualNetworkLinkName':
          ?dnsResolverPolicyVirtualNetworkLinkName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'virtualNetwork':
          pulumi.Input.mapInputValue<SubResource, Map<String, dynamic>>(
            virtualNetwork,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsResolverPolicyName: pulumi.decodeInput(
        map['dnsResolverPolicyName'],
        pulumi.decodeString,
      ),
      dnsResolverPolicyVirtualNetworkLinkName: pulumi.decodeOptionalInput(
        map['dnsResolverPolicyVirtualNetworkLinkName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualNetwork: pulumi.decodeObjectInput(
        map['virtualNetwork'],
        SubResource.fromMap,
      ),
    );
  }
}
