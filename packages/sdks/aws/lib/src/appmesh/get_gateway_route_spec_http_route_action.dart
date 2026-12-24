// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gateway_route_spec_http_route_action_rewrite.dart';
import 'get_gateway_route_spec_http_route_action_target.dart';

class const GetGatewayRouteSpecHttpRouteAction({
  required final pulumi.Input<List<GetGatewayRouteSpecHttpRouteActionRewrite>>
  rewrites,
  required final pulumi.Input<List<GetGatewayRouteSpecHttpRouteActionTarget>>
  targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rewrites':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttpRouteActionRewrite>,
            List<Map<String, dynamic>>
          >(
            rewrites,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttpRouteActionRewrite,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targets':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttpRouteActionTarget>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttpRouteActionTarget,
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
          GetGatewayRouteSpecHttpRouteActionRewrite.fromMap,
        ),
      ),
      targets: pulumi.decodeInput(
        map['targets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecHttpRouteActionTarget.fromMap,
        ),
      ),
    );
  }
}
