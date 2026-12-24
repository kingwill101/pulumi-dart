// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_route_spec_grpc_route_action_target_virtual_service.dart';

class const GatewayRouteSpecGrpcRouteActionTarget({
  /// Port number to match from the request.
  final pulumi.Input<int?>? port,

  /// Virtual service gateway route target. See `spec.http2_route.action.target.virtual_service` Block for details.
  required final pulumi.Input<
    GatewayRouteSpecGrpcRouteActionTargetVirtualService
  >
  virtualService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'port': ?port,
      'virtualService':
          pulumi.Input.mapInputValue<
            GatewayRouteSpecGrpcRouteActionTargetVirtualService,
            Map<String, dynamic>
          >(virtualService, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      virtualService: pulumi.decodeObjectInput(
        map['virtualService'],
        GatewayRouteSpecGrpcRouteActionTargetVirtualService.fromMap,
      ),
    );
  }
}
