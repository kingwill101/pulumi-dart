// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'point_to_point_vpn_gateway_connection_configuration_route.dart';
import 'point_to_point_vpn_gateway_connection_configuration_vpn_client_address_pool.dart';

class const PointToPointVpnGatewayConnectionConfiguration({
  /// Should Internet Security be enabled to secure internet traffic? Defaults to `false`.
  final pulumi.Input<bool?>? internetSecurityEnabled,

  /// The Name which should be used for this Connection Configuration.
  required final pulumi.Input<String> name,

  /// A `route` block as defined below.
  final pulumi.Input<PointToPointVpnGatewayConnectionConfigurationRoute?>?
  route,

  /// A `vpnClientAddressPool` block as defined below.
  required final pulumi.Input<
    PointToPointVpnGatewayConnectionConfigurationVpnClientAddressPool
  >
  vpnClientAddressPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'internetSecurityEnabled': ?internetSecurityEnabled,
      'name': name,
      'route':
          ?pulumi.Input.mapOptionalInputValue<
            PointToPointVpnGatewayConnectionConfigurationRoute,
            Map<String, dynamic>
          >(route, (value) => value.toMap()),
      'vpnClientAddressPool':
          pulumi.Input.mapInputValue<
            PointToPointVpnGatewayConnectionConfigurationVpnClientAddressPool,
            Map<String, dynamic>
          >(vpnClientAddressPool, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      internetSecurityEnabled: pulumi.decodeOptionalInput(
        map['internetSecurityEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      route: pulumi.decodeOptionalObjectInput(
        map['route'],
        PointToPointVpnGatewayConnectionConfigurationRoute.fromMap,
      ),
      vpnClientAddressPool: pulumi.decodeObjectInput(
        map['vpnClientAddressPool'],
        PointToPointVpnGatewayConnectionConfigurationVpnClientAddressPool
            .fromMap,
      ),
    );
  }
}
