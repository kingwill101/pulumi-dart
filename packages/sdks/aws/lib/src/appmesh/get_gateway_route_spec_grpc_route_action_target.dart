// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gateway_route_spec_grpc_route_action_target_virtual_service.dart';

class const GetGatewayRouteSpecGrpcRouteActionTarget({
  required final pulumi.Input<int> port,
  required final pulumi.Input<
    List<GetGatewayRouteSpecGrpcRouteActionTargetVirtualService>
  >
  virtualServices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'port': port,
      'virtualServices':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecGrpcRouteActionTargetVirtualService>,
            List<Map<String, dynamic>>
          >(
            virtualServices,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecGrpcRouteActionTargetVirtualService,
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
          GetGatewayRouteSpecGrpcRouteActionTargetVirtualService.fromMap,
        ),
      ),
    );
  }
}
