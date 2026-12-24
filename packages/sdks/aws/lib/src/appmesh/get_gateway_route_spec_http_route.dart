// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gateway_route_spec_http_route_action.dart';
import 'get_gateway_route_spec_http_route_match.dart';

class const GetGatewayRouteSpecHttpRoute({
  required final pulumi.Input<List<GetGatewayRouteSpecHttpRouteAction>> actions,
  required final pulumi.Input<List<GetGatewayRouteSpecHttpRouteMatch>> matches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttpRouteAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttpRouteAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'matches':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttpRouteMatch>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttpRouteMatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecHttpRouteAction.fromMap,
        ),
      ),
      matches: pulumi.decodeInput(
        map['matches'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecHttpRouteMatch.fromMap,
        ),
      ),
    );
  }
}
