// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A routing configuration attached to a network resource. The message includes the list of routers associated with the network, and a flag indicating the type of routing behavior to enforce network-wide.
class const NetworkRoutingConfigResponse({
  /// Enable comparison of Multi-Exit Discriminators (MED) across routes with different neighbor ASNs when using the STANDARD BGP best path selection algorithm.
  required final pulumi.Input<bool> bgpAlwaysCompareMed,

  /// The BGP best path selection algorithm to be employed within this network for dynamic routes learned by Cloud Routers. Can be LEGACY (default) or STANDARD.
  required final pulumi.Input<String> bgpBestPathSelectionMode,

  /// Allows to define a preferred approach for handling inter-region cost in the selection process when using the STANDARD BGP best path selection algorithm. Can be DEFAULT or ADD_COST_TO_MED.
  required final pulumi.Input<String> bgpInterRegionCost,

  /// The network-wide routing mode to use. If set to REGIONAL, this network's Cloud Routers will only advertise routes with subnets of this network in the same region as the router. If set to GLOBAL, this network's Cloud Routers will advertise routes with all subnets of this network, across regions.
  required final pulumi.Input<String> routingMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpAlwaysCompareMed': bgpAlwaysCompareMed,
      'bgpBestPathSelectionMode': bgpBestPathSelectionMode,
      'bgpInterRegionCost': bgpInterRegionCost,
      'routingMode': routingMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpAlwaysCompareMed: pulumi.decodeInput(
        map['bgpAlwaysCompareMed'],
        pulumi.decodeBool,
      ),
      bgpBestPathSelectionMode: pulumi.decodeInput(
        map['bgpBestPathSelectionMode'],
        pulumi.decodeString,
      ),
      bgpInterRegionCost: pulumi.decodeInput(
        map['bgpInterRegionCost'],
        pulumi.decodeString,
      ),
      routingMode: pulumi.decodeInput(map['routingMode'], pulumi.decodeString),
    );
  }
}
