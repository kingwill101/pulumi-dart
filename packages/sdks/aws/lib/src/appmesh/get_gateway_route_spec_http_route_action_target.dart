// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gateway_route_spec_http_route_action_target_virtual_service.dart';

class const GetGatewayRouteSpecHttpRouteActionTarget({
  required final pulumi.Input<int> port,
  required final pulumi.Input<
    List<GetGatewayRouteSpecHttpRouteActionTargetVirtualService>
  >
  virtualServices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'port': port,
      'virtualServices':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttpRouteActionTargetVirtualService>,
            List<Map<String, dynamic>>
          >(
            virtualServices,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttpRouteActionTargetVirtualService,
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
          GetGatewayRouteSpecHttpRouteActionTargetVirtualService.fromMap,
        ),
      ),
    );
  }
}
