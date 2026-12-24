// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_circuit_peering_config.dart';
import 'sub_resource.dart';

/// Contains IPv6 peering config.
class const Ipv6ExpressRouteCircuitPeeringConfig({
  /// The Microsoft peering configuration.
  final pulumi.Input<ExpressRouteCircuitPeeringConfig?>? microsoftPeeringConfig,

  /// The primary address prefix.
  final pulumi.Input<String?>? primaryPeerAddressPrefix,

  /// The reference to the RouteFilter resource.
  final pulumi.Input<SubResource?>? routeFilter,

  /// The secondary address prefix.
  final pulumi.Input<String?>? secondaryPeerAddressPrefix,

  /// The state of peering.
  final pulumi.Input<dynamic>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'microsoftPeeringConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ExpressRouteCircuitPeeringConfig,
            Map<String, dynamic>
          >(microsoftPeeringConfig, (value) => value.toMap()),
      'primaryPeerAddressPrefix': ?primaryPeerAddressPrefix,
      'routeFilter':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(routeFilter, (value) => value.toMap()),
      'secondaryPeerAddressPrefix': ?secondaryPeerAddressPrefix,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      microsoftPeeringConfig: pulumi.decodeOptionalObjectInput(
        map['microsoftPeeringConfig'],
        ExpressRouteCircuitPeeringConfig.fromMap,
      ),
      primaryPeerAddressPrefix: pulumi.decodeOptionalInput(
        map['primaryPeerAddressPrefix'],
        pulumi.decodeString,
      ),
      routeFilter: pulumi.decodeOptionalObjectInput(
        map['routeFilter'],
        SubResource.fromMap,
      ),
      secondaryPeerAddressPrefix: pulumi.decodeOptionalInput(
        map['secondaryPeerAddressPrefix'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
    );
  }
}
