// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_route_spec_http_route_action_rewrite_hostname.dart';
import 'gateway_route_spec_http_route_action_rewrite_path.dart';
import 'gateway_route_spec_http_route_action_rewrite_prefix.dart';

class const GatewayRouteSpecHttpRouteActionRewrite({
  /// Host name to match on. See `spec.http2_route.match.hostname` Block for details.
  final pulumi.Input<GatewayRouteSpecHttpRouteActionRewriteHostname?>? hostname,

  /// Client request path to match on. See `spec.http2_route.match.path` Block for details.
  final pulumi.Input<GatewayRouteSpecHttpRouteActionRewritePath?>? path,

  /// Header value sent by the client must begin with the specified characters.
  final pulumi.Input<GatewayRouteSpecHttpRouteActionRewritePrefix?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostname':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayRouteSpecHttpRouteActionRewriteHostname,
            Map<String, dynamic>
          >(hostname, (value) => value.toMap()),
      'path':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayRouteSpecHttpRouteActionRewritePath,
            Map<String, dynamic>
          >(path, (value) => value.toMap()),
      'prefix':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayRouteSpecHttpRouteActionRewritePrefix,
            Map<String, dynamic>
          >(prefix, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeOptionalObjectInput(
        map['hostname'],
        GatewayRouteSpecHttpRouteActionRewriteHostname.fromMap,
      ),
      path: pulumi.decodeOptionalObjectInput(
        map['path'],
        GatewayRouteSpecHttpRouteActionRewritePath.fromMap,
      ),
      prefix: pulumi.decodeOptionalObjectInput(
        map['prefix'],
        GatewayRouteSpecHttpRouteActionRewritePrefix.fromMap,
      ),
    );
  }
}
