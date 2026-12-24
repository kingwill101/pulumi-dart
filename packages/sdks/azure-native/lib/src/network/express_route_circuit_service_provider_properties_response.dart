// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains ServiceProviderProperties in an ExpressRouteCircuit.
class const ExpressRouteCircuitServiceProviderPropertiesResponse({
  /// The BandwidthInMbps.
  final pulumi.Input<int?>? bandwidthInMbps,

  /// The peering location.
  final pulumi.Input<String?>? peeringLocation,

  /// The serviceProviderName.
  final pulumi.Input<String?>? serviceProviderName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidthInMbps': ?bandwidthInMbps,
      'peeringLocation': ?peeringLocation,
      'serviceProviderName': ?serviceProviderName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bandwidthInMbps: pulumi.decodeOptionalInput(
        map['bandwidthInMbps'],
        pulumi.decodeInt,
      ),
      peeringLocation: pulumi.decodeOptionalInput(
        map['peeringLocation'],
        pulumi.decodeString,
      ),
      serviceProviderName: pulumi.decodeOptionalInput(
        map['serviceProviderName'],
        pulumi.decodeString,
      ),
    );
  }
}
