// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_route_spec_http2_route_action_target_virtual_service.dart';

class const GatewayRouteSpecHttp2RouteActionTarget({
  /// Port number to match from the request.
  final pulumi.Input<int?>? port,

  /// Virtual service gateway route target. See `spec.http2_route.action.target.virtual_service` Block for details.
  required final pulumi.Input<
    GatewayRouteSpecHttp2RouteActionTargetVirtualService
  >
  virtualService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'port': ?port,
      'virtualService':
          pulumi.Input.mapInputValue<
            GatewayRouteSpecHttp2RouteActionTargetVirtualService,
            Map<String, dynamic>
          >(virtualService, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      virtualService: pulumi.decodeObjectInput(
        map['virtualService'],
        GatewayRouteSpecHttp2RouteActionTargetVirtualService.fromMap,
      ),
    );
  }
}
