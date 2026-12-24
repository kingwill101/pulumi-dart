// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_express_route_port_authorization_args_doc}
/// Arguments for getExpressRoutePortAuthorization.
/// {@endtemplate}
/// {@macro pulumi_network_get_express_route_port_authorization_args_doc}
class const GetExpressRoutePortAuthorizationArgs({
  /// The name of the authorization.
  required final pulumi.Input<String> authorizationName,

  /// The name of the express route port.
  required final pulumi.Input<String> expressRoutePortName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationName': authorizationName,
      'expressRoutePortName': expressRoutePortName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationName: pulumi.decodeInput(
        map['authorizationName'],
        pulumi.decodeString,
      ),
      expressRoutePortName: pulumi.decodeInput(
        map['expressRoutePortName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
