// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dnsresolver_list_dns_resolver_policy_by_virtual_network_args_doc}
/// Arguments for listDnsResolverPolicyByVirtualNetwork.
/// {@endtemplate}
/// {@macro pulumi_dnsresolver_list_dns_resolver_policy_by_virtual_network_args_doc}
class const ListDnsResolverPolicyByVirtualNetworkArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the virtual network.
  required final pulumi.Input<String> virtualNetworkName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'virtualNetworkName': virtualNetworkName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualNetworkName: pulumi.decodeInput(
        map['virtualNetworkName'],
        pulumi.decodeString,
      ),
    );
  }
}
