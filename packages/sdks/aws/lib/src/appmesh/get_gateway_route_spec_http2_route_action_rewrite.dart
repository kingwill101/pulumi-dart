// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gateway_route_spec_http2_route_action_rewrite_hostname.dart';
import 'get_gateway_route_spec_http2_route_action_rewrite_path.dart';
import 'get_gateway_route_spec_http2_route_action_rewrite_prefix.dart';

class const GetGatewayRouteSpecHttp2RouteActionRewrite({
  required final pulumi.Input<
    List<GetGatewayRouteSpecHttp2RouteActionRewriteHostname>
  >
  hostnames,
  required final pulumi.Input<
    List<GetGatewayRouteSpecHttp2RouteActionRewritePath>
  >
  paths,
  required final pulumi.Input<
    List<GetGatewayRouteSpecHttp2RouteActionRewritePrefix>
  >
  prefixes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostnames':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttp2RouteActionRewriteHostname>,
            List<Map<String, dynamic>>
          >(
            hostnames,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttp2RouteActionRewriteHostname,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'paths':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttp2RouteActionRewritePath>,
            List<Map<String, dynamic>>
          >(
            paths,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttp2RouteActionRewritePath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'prefixes':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttp2RouteActionRewritePrefix>,
            List<Map<String, dynamic>>
          >(
            prefixes,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttp2RouteActionRewritePrefix,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostnames: pulumi.decodeInput(
        map['hostnames'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecHttp2RouteActionRewriteHostname.fromMap,
        ),
      ),
      paths: pulumi.decodeInput(
        map['paths'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecHttp2RouteActionRewritePath.fromMap,
        ),
      ),
      prefixes: pulumi.decodeInput(
        map['prefixes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecHttp2RouteActionRewritePrefix.fromMap,
        ),
      ),
    );
  }
}
