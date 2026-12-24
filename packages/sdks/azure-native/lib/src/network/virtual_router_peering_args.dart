// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_virtual_router_peering_args_doc}
/// The set of arguments for VirtualRouterPeering.
/// {@endtemplate}
/// {@macro pulumi_network_virtual_router_peering_args_doc}
class const VirtualRouterPeeringArgs({
  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the virtual router peering that is unique within a virtual router.
  final pulumi.Input<String?>? name,

  /// Peer ASN.
  final pulumi.Input<double?>? peerAsn,

  /// Peer IP.
  final pulumi.Input<String?>? peerIp,

  /// The name of the Virtual Router Peering.
  final pulumi.Input<String?>? peeringName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Virtual Router.
  required final pulumi.Input<String> virtualRouterName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'peerAsn': ?peerAsn,
      'peerIp': ?peerIp,
      'peeringName': ?peeringName,
      'resourceGroupName': resourceGroupName,
      'virtualRouterName': virtualRouterName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      peerAsn: pulumi.decodeOptionalInput(map['peerAsn'], pulumi.decodeNumber),
      peerIp: pulumi.decodeOptionalInput(map['peerIp'], pulumi.decodeString),
      peeringName: pulumi.decodeOptionalInput(
        map['peeringName'],
        pulumi.decodeString,
      ),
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
