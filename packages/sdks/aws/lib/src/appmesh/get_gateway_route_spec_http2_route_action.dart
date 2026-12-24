// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gateway_route_spec_http2_route_action_rewrite.dart';
import 'get_gateway_route_spec_http2_route_action_target.dart';

class const GetGatewayRouteSpecHttp2RouteAction({
  required final pulumi.Input<List<GetGatewayRouteSpecHttp2RouteActionRewrite>>
  rewrites,
  required final pulumi.Input<List<GetGatewayRouteSpecHttp2RouteActionTarget>>
  targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rewrites':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttp2RouteActionRewrite>,
            List<Map<String, dynamic>>
          >(
            rewrites,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttp2RouteActionRewrite,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targets':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttp2RouteActionTarget>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttp2RouteActionTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rewrites: pulumi.decodeInput(
        map['rewrites'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecHttp2RouteActionRewrite.fromMap,
        ),
      ),
      targets: pulumi.decodeInput(
        map['targets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecHttp2RouteActionTarget.fromMap,
        ),
      ),
    );
  }
}
