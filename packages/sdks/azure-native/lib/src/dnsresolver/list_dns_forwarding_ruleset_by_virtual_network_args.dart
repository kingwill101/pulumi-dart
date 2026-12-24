// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dnsresolver_list_dns_forwarding_ruleset_by_virtual_network_args_doc}
/// Arguments for listDnsForwardingRulesetByVirtualNetwork.
/// {@endtemplate}
/// {@macro pulumi_dnsresolver_list_dns_forwarding_ruleset_by_virtual_network_args_doc}
class const ListDnsForwardingRulesetByVirtualNetworkArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The maximum number of results to return. If not specified, returns up to 100 results.
  final pulumi.Input<int?>? top,

  /// The name of the virtual network.
  required final pulumi.Input<String> virtualNetworkName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'top': ?top,
      'virtualNetworkName': virtualNetworkName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      top: pulumi.decodeOptionalInput(map['top'], pulumi.decodeInt),
      virtualNetworkName: pulumi.decodeInput(
        map['virtualNetworkName'],
        pulumi.decodeString,
      ),
    );
  }
}
