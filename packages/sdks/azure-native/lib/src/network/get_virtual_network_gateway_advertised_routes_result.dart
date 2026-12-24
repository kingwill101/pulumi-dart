// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_route_response.dart';

/// Result data returned by getVirtualNetworkGatewayAdvertisedRoutes.
class const GetVirtualNetworkGatewayAdvertisedRoutesResult({
  /// List of gateway routes.
  final List<GatewayRouteResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GatewayRouteResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(value, GatewayRouteResponse.fromMap),
      ),
    );
  }
}
