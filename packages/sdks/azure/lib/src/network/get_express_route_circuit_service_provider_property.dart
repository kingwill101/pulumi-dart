// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetExpressRouteCircuitServiceProviderProperty({
  /// The bandwidth in Mbps of the ExpressRoute circuit.
  required final pulumi.Input<int> bandwidthInMbps,

  /// The name of the peering location and **not** the Azure resource location.
  required final pulumi.Input<String> peeringLocation,

  /// The name of the ExpressRoute Service Provider.
  required final pulumi.Input<String> serviceProviderName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidthInMbps': bandwidthInMbps,
      'peeringLocation': peeringLocation,
      'serviceProviderName': serviceProviderName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bandwidthInMbps: pulumi.decodeInput(
        map['bandwidthInMbps'],
        pulumi.decodeInt,
      ),
      peeringLocation: pulumi.decodeInput(
        map['peeringLocation'],
        pulumi.decodeString,
      ),
      serviceProviderName: pulumi.decodeInput(
        map['serviceProviderName'],
        pulumi.decodeString,
      ),
    );
  }
}
