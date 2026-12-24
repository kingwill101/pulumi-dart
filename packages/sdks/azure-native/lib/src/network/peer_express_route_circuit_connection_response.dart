// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// Peer Express Route Circuit Connection in an ExpressRouteCircuitPeering resource.
class const PeerExpressRouteCircuitConnectionResponse({
  /// /29 IP address space to carve out Customer addresses for tunnels.
  final pulumi.Input<String?>? addressPrefix,

  /// The resource guid of the authorization used for the express route circuit connection.
  final pulumi.Input<String?>? authResourceGuid,

  /// Express Route Circuit connection state.
  required final pulumi.Input<String> circuitConnectionStatus,

  /// The name of the express route circuit connection resource.
  final pulumi.Input<String?>? connectionName,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Reference to Express Route Circuit Private Peering Resource of the circuit.
  final pulumi.Input<SubResourceResponse?>? expressRouteCircuitPeering,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Reference to Express Route Circuit Private Peering Resource of the peered circuit.
  final pulumi.Input<SubResourceResponse?>? peerExpressRouteCircuitPeering,

  /// The provisioning state of the peer express route circuit connection resource.
  required final pulumi.Input<String> provisioningState,

  /// Type of the resource.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': ?addressPrefix,
      'authResourceGuid': ?authResourceGuid,
      'circuitConnectionStatus': circuitConnectionStatus,
      'connectionName': ?connectionName,
      'etag': etag,
      'expressRouteCircuitPeering':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(expressRouteCircuitPeering, (value) => value.toMap()),
      'id': ?id,
      'name': ?name,
      'peerExpressRouteCircuitPeering':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(peerExpressRouteCircuitPeering, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeOptionalInput(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      authResourceGuid: pulumi.decodeOptionalInput(
        map['authResourceGuid'],
        pulumi.decodeString,
      ),
      circuitConnectionStatus: pulumi.decodeInput(
        map['circuitConnectionStatus'],
        pulumi.decodeString,
      ),
      connectionName: pulumi.decodeOptionalInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      expressRouteCircuitPeering: pulumi.decodeOptionalObjectInput(
        map['expressRouteCircuitPeering'],
        SubResourceResponse.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      peerExpressRouteCircuitPeering: pulumi.decodeOptionalObjectInput(
        map['peerExpressRouteCircuitPeering'],
        SubResourceResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
