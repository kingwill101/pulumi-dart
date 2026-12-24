// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_express_route_circuit_authorization_args_doc}
/// The set of arguments for ExpressRouteCircuitAuthorization.
/// {@endtemplate}
/// {@macro pulumi_network_express_route_circuit_authorization_args_doc}
class const ExpressRouteCircuitAuthorizationArgs({
  /// The authorization key.
  final pulumi.Input<String?>? authorizationKey,

  /// The name of the authorization.
  final pulumi.Input<String?>? authorizationName,

  /// The authorization use status.
  final pulumi.Input<dynamic>? authorizationUseStatus,

  /// The name of the express route circuit.
  required final pulumi.Input<String> circuitName,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationKey': ?authorizationKey,
      'authorizationName': ?authorizationName,
      'authorizationUseStatus': ?authorizationUseStatus,
      'circuitName': circuitName,
      'id': ?id,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationKey: pulumi.decodeOptionalInput(
        map['authorizationKey'],
        pulumi.decodeString,
      ),
      authorizationName: pulumi.decodeOptionalInput(
        map['authorizationName'],
        pulumi.decodeString,
      ),
      authorizationUseStatus: pulumi.decodeOptionalInput(
        map['authorizationUseStatus'],
        (value) => value,
      ),
      circuitName: pulumi.decodeInput(map['circuitName'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
