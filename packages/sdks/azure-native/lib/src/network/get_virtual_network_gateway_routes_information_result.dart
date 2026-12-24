// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'circuit_metadata_map_response.dart';
import 'gateway_route_set_response.dart';

/// Result data returned by getVirtualNetworkGatewayRoutesInformation.
class const GetVirtualNetworkGatewayRoutesInformationResult({
  /// Dictionary containing map of the circuit id and circuit details
  final Map<String, CircuitMetadataMapResponse>? circuitsMetadataMap,

  /// Timestamp denoting the last time when the route sets were computed for the gateway
  final String? lastComputedTime,

  /// Timestamp denoting the next eligible time to re-compute the route sets for the gateway
  final String? nextEligibleComputeTime,

  /// Version for the route set
  final String? routeSetVersion,

  /// List of Gateway Route Sets
  final List<GatewayRouteSetResponse>? routeSets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'circuitsMetadataMap': ?switch (circuitsMetadataMap) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            CircuitMetadataMapResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'lastComputedTime': ?lastComputedTime,
      'nextEligibleComputeTime': ?nextEligibleComputeTime,
      'routeSetVersion': ?routeSetVersion,
      'routeSets': ?switch (routeSets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GatewayRouteSetResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      circuitsMetadataMap: pulumi.decodeOptional(
        map['circuitsMetadataMap'],
        (value) =>
            pulumi.decodeObjectMap(value, CircuitMetadataMapResponse.fromMap),
      ),
      lastComputedTime: pulumi.decodeOptional(
        map['lastComputedTime'],
        pulumi.decodeString,
      ),
      nextEligibleComputeTime: pulumi.decodeOptional(
        map['nextEligibleComputeTime'],
        pulumi.decodeString,
      ),
      routeSetVersion: pulumi.decodeOptional(
        map['routeSetVersion'],
        pulumi.decodeString,
      ),
      routeSets: pulumi.decodeOptional(
        map['routeSets'],
        (value) =>
            pulumi.decodeObjectList(value, GatewayRouteSetResponse.fromMap),
      ),
    );
  }
}
