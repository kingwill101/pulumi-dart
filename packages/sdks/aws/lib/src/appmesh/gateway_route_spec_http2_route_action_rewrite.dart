// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_route_spec_http2_route_action_rewrite_hostname.dart';
import 'gateway_route_spec_http2_route_action_rewrite_path.dart';
import 'gateway_route_spec_http2_route_action_rewrite_prefix.dart';

class const GatewayRouteSpecHttp2RouteActionRewrite({
  /// Host name to match on. See `spec.http2_route.match.hostname` Block for details.
  final pulumi.Input<GatewayRouteSpecHttp2RouteActionRewriteHostname?>?
  hostname,

  /// Client request path to match on. See `spec.http2_route.match.path` Block for details.
  final pulumi.Input<GatewayRouteSpecHttp2RouteActionRewritePath?>? path,

  /// Header value sent by the client must begin with the specified characters.
  final pulumi.Input<GatewayRouteSpecHttp2RouteActionRewritePrefix?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostname':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayRouteSpecHttp2RouteActionRewriteHostname,
            Map<String, dynamic>
          >(hostname, (value) => value.toMap()),
      'path':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayRouteSpecHttp2RouteActionRewritePath,
            Map<String, dynamic>
          >(path, (value) => value.toMap()),
      'prefix':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayRouteSpecHttp2RouteActionRewritePrefix,
            Map<String, dynamic>
          >(prefix, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeOptionalObjectInput(
        map['hostname'],
        GatewayRouteSpecHttp2RouteActionRewriteHostname.fromMap,
      ),
      path: pulumi.decodeOptionalObjectInput(
        map['path'],
        GatewayRouteSpecHttp2RouteActionRewritePath.fromMap,
      ),
      prefix: pulumi.decodeOptionalObjectInput(
        map['prefix'],
        GatewayRouteSpecHttp2RouteActionRewritePrefix.fromMap,
      ),
    );
  }
}
