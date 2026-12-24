// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gateway_route_spec_http2_route_action_target_virtual_service.dart';

class const GetGatewayRouteSpecHttp2RouteActionTarget({
  required final pulumi.Input<int> port,
  required final pulumi.Input<
    List<GetGatewayRouteSpecHttp2RouteActionTargetVirtualService>
  >
  virtualServices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'port': port,
      'virtualServices':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttp2RouteActionTargetVirtualService>,
            List<Map<String, dynamic>>
          >(
            virtualServices,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttp2RouteActionTargetVirtualService,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      virtualServices: pulumi.decodeInput(
        map['virtualServices'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecHttp2RouteActionTargetVirtualService.fromMap,
        ),
      ),
    );
  }
}
