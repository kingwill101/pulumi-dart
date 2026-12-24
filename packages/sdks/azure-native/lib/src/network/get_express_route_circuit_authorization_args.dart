// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_express_route_circuit_authorization_args_doc}
/// Arguments for getExpressRouteCircuitAuthorization.
/// {@endtemplate}
/// {@macro pulumi_network_get_express_route_circuit_authorization_args_doc}
class const GetExpressRouteCircuitAuthorizationArgs({
  /// The name of the authorization.
  required final pulumi.Input<String> authorizationName,

  /// The name of the express route circuit.
  required final pulumi.Input<String> circuitName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationName': authorizationName,
      'circuitName': circuitName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationName: pulumi.decodeInput(
        map['authorizationName'],
        pulumi.decodeString,
      ),
      circuitName: pulumi.decodeInput(map['circuitName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
