// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_express_route_cross_connection_peering_args_doc}
/// Arguments for getExpressRouteCrossConnectionPeering.
/// {@endtemplate}
/// {@macro pulumi_network_get_express_route_cross_connection_peering_args_doc}
class const GetExpressRouteCrossConnectionPeeringArgs({
  /// The name of the ExpressRouteCrossConnection.
  required final pulumi.Input<String> crossConnectionName,

  /// The name of the peering.
  required final pulumi.Input<String> peeringName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossConnectionName': crossConnectionName,
      'peeringName': peeringName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossConnectionName: pulumi.decodeInput(
        map['crossConnectionName'],
        pulumi.decodeString,
      ),
      peeringName: pulumi.decodeInput(map['peeringName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
