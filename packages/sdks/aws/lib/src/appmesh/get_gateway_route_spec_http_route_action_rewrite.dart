// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gateway_route_spec_http_route_action_rewrite_hostname.dart';
import 'get_gateway_route_spec_http_route_action_rewrite_path.dart';
import 'get_gateway_route_spec_http_route_action_rewrite_prefix.dart';

class const GetGatewayRouteSpecHttpRouteActionRewrite({
  required final pulumi.Input<
    List<GetGatewayRouteSpecHttpRouteActionRewriteHostname>
  >
  hostnames,
  required final pulumi.Input<
    List<GetGatewayRouteSpecHttpRouteActionRewritePath>
  >
  paths,
  required final pulumi.Input<
    List<GetGatewayRouteSpecHttpRouteActionRewritePrefix>
  >
  prefixes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostnames':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttpRouteActionRewriteHostname>,
            List<Map<String, dynamic>>
          >(
            hostnames,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttpRouteActionRewriteHostname,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'paths':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttpRouteActionRewritePath>,
            List<Map<String, dynamic>>
          >(
            paths,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttpRouteActionRewritePath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'prefixes':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttpRouteActionRewritePrefix>,
            List<Map<String, dynamic>>
          >(
            prefixes,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttpRouteActionRewritePrefix,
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
          GetGatewayRouteSpecHttpRouteActionRewriteHostname.fromMap,
        ),
      ),
      paths: pulumi.decodeInput(
        map['paths'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecHttpRouteActionRewritePath.fromMap,
        ),
      ),
      prefixes: pulumi.decodeInput(
        map['prefixes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecHttpRouteActionRewritePrefix.fromMap,
        ),
      ),
    );
  }
}
