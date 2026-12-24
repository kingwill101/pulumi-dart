// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'static_route_response.dart';
import 'static_routes_configget_p2s_vpn_gateway_p2s_vpn_connection_health_response.dart';
import 'sub_resource_response.dart';

/// List of routes that control routing from VirtualHub into a virtual network connection.
class const VnetRoutegetP2sVpnGatewayP2sVpnConnectionHealthResponse({
  /// The list of references to HubBgpConnection objects.
  required final pulumi.Input<List<SubResourceResponse>> bgpConnections,

  /// List of all Static Routes.
  final pulumi.Input<List<StaticRouteResponse>?>? staticRoutes,

  /// Configuration for static routes on this HubVnetConnection.
  final pulumi.Input<
    StaticRoutesConfiggetP2sVpnGatewayP2sVpnConnectionHealthResponse?
  >?
  staticRoutesConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpConnections':
          pulumi.Input.mapInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            bgpConnections,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'staticRoutes':
          ?pulumi.Input.mapOptionalInputValue<
            List<StaticRouteResponse>,
            List<Map<String, dynamic>>
          >(
            staticRoutes,
            (value) =>
                pulumi.Input.encodeList<
                  StaticRouteResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'staticRoutesConfig':
          ?pulumi.Input.mapOptionalInputValue<
            StaticRoutesConfiggetP2sVpnGatewayP2sVpnConnectionHealthResponse,
            Map<String, dynamic>
          >(staticRoutesConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpConnections: pulumi.decodeInput(
        map['bgpConnections'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      staticRoutes: pulumi.decodeOptionalInput(
        map['staticRoutes'],
        (value) => pulumi.decodeObjectList(value, StaticRouteResponse.fromMap),
      ),
      staticRoutesConfig: pulumi.decodeOptionalObjectInput(
        map['staticRoutesConfig'],
        StaticRoutesConfiggetP2sVpnGatewayP2sVpnConnectionHealthResponse
            .fromMap,
      ),
    );
  }
}
