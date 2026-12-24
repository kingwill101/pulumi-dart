// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// {@template pulumi_network_virtual_hub_bgp_connection_args_doc}
/// The set of arguments for VirtualHubBgpConnection.
/// {@endtemplate}
/// {@macro pulumi_network_virtual_hub_bgp_connection_args_doc}
class const VirtualHubBgpConnectionArgs({
  /// The name of the connection.
  final pulumi.Input<String?>? connectionName,

  /// The reference to the HubVirtualNetworkConnection resource.
  final pulumi.Input<SubResource?>? hubVirtualNetworkConnection,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the connection.
  final pulumi.Input<String?>? name,

  /// Peer ASN.
  final pulumi.Input<double?>? peerAsn,

  /// Peer IP.
  final pulumi.Input<String?>? peerIp,

  /// The resource group name of the VirtualHub.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the VirtualHub.
  required final pulumi.Input<String> virtualHubName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': ?connectionName,
      'hubVirtualNetworkConnection':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(hubVirtualNetworkConnection, (value) => value.toMap()),
      'id': ?id,
      'name': ?name,
      'peerAsn': ?peerAsn,
      'peerIp': ?peerIp,
      'resourceGroupName': resourceGroupName,
      'virtualHubName': virtualHubName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeOptionalInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      hubVirtualNetworkConnection: pulumi.decodeOptionalObjectInput(
        map['hubVirtualNetworkConnection'],
        SubResource.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      peerAsn: pulumi.decodeOptionalInput(map['peerAsn'], pulumi.decodeNumber),
      peerIp: pulumi.decodeOptionalInput(map['peerIp'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualHubName: pulumi.decodeInput(
        map['virtualHubName'],
        pulumi.decodeString,
      ),
    );
  }
}
