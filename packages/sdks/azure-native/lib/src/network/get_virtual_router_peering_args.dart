// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_virtual_router_peering_args_doc}
/// Arguments for getVirtualRouterPeering.
/// {@endtemplate}
/// {@macro pulumi_network_get_virtual_router_peering_args_doc}
class const GetVirtualRouterPeeringArgs({
  /// The name of the Virtual Router Peering.
  required final pulumi.Input<String> peeringName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Virtual Router.
  required final pulumi.Input<String> virtualRouterName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'peeringName': peeringName,
      'resourceGroupName': resourceGroupName,
      'virtualRouterName': virtualRouterName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      peeringName: pulumi.decodeInput(map['peeringName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualRouterName: pulumi.decodeInput(
        map['virtualRouterName'],
        pulumi.decodeString,
      ),
    );
  }
}
