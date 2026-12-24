// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_global_reach_connection_args_doc}
/// The set of arguments for GlobalReachConnection.
/// {@endtemplate}
/// {@macro pulumi_avs_global_reach_connection_args_doc}
class const GlobalReachConnectionArgs({
  /// Authorization key from the peer express route used for the global reach
  /// connection
  final pulumi.Input<String?>? authorizationKey,

  /// The ID of the Private Cloud's ExpressRoute Circuit that is participating in the
  /// global reach connection
  final pulumi.Input<String?>? expressRouteId,

  /// Name of the global reach connection
  final pulumi.Input<String?>? globalReachConnectionName,

  /// Identifier of the ExpressRoute Circuit to peer with in the global reach
  /// connection
  final pulumi.Input<String?>? peerExpressRouteCircuit,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationKey': ?authorizationKey,
      'expressRouteId': ?expressRouteId,
      'globalReachConnectionName': ?globalReachConnectionName,
      'peerExpressRouteCircuit': ?peerExpressRouteCircuit,
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationKey: pulumi.decodeOptionalInput(
        map['authorizationKey'],
        pulumi.decodeString,
      ),
      expressRouteId: pulumi.decodeOptionalInput(
        map['expressRouteId'],
        pulumi.decodeString,
      ),
      globalReachConnectionName: pulumi.decodeOptionalInput(
        map['globalReachConnectionName'],
        pulumi.decodeString,
      ),
      peerExpressRouteCircuit: pulumi.decodeOptionalInput(
        map['peerExpressRouteCircuit'],
        pulumi.decodeString,
      ),
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
