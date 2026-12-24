// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_express_route_port_args_doc}
/// Arguments for getExpressRoutePort.
/// {@endtemplate}
/// {@macro pulumi_network_get_express_route_port_args_doc}
class const GetExpressRoutePortArgs({
  /// The name of ExpressRoutePort.
  required final pulumi.Input<String> expressRoutePortName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expressRoutePortName': expressRoutePortName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
