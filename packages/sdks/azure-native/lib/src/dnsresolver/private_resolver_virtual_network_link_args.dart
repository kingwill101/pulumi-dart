// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// {@template pulumi_dnsresolver_private_resolver_virtual_network_link_args_doc}
/// The set of arguments for PrivateResolverVirtualNetworkLink.
/// {@endtemplate}
/// {@macro pulumi_dnsresolver_private_resolver_virtual_network_link_args_doc}
class const PrivateResolverVirtualNetworkLinkArgs({
  /// The name of the DNS forwarding ruleset.
  required final pulumi.Input<String> dnsForwardingRulesetName,

  /// Metadata attached to the virtual network link.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The reference to the virtual network. This cannot be changed after creation.
  required final pulumi.Input<SubResource> virtualNetwork,

  /// The name of the virtual network link.
  final pulumi.Input<String?>? virtualNetworkLinkName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsForwardingRulesetName': dnsForwardingRulesetName,
      'metadata': ?metadata,
      'resourceGroupName': resourceGroupName,
      'virtualNetwork':
          pulumi.Input.mapInputValue<SubResource, Map<String, dynamic>>(
            virtualNetwork,
            (value) => value.toMap(),
          ),
      'virtualNetworkLinkName': ?virtualNetworkLinkName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsForwardingRulesetName: pulumi.decodeInput(
        map['dnsForwardingRulesetName'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualNetwork: pulumi.decodeObjectInput(
        map['virtualNetwork'],
        SubResource.fromMap,
      ),
      virtualNetworkLinkName: pulumi.decodeOptionalInput(
        map['virtualNetworkLinkName'],
        pulumi.decodeString,
      ),
    );
  }
}
