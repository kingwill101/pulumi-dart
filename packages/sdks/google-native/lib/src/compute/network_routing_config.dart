// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_routing_config_bgp_best_path_selection_mode.dart';
import 'network_routing_config_bgp_inter_region_cost.dart';
import 'network_routing_config_routing_mode.dart';

/// A routing configuration attached to a network resource. The message includes the list of routers associated with the network, and a flag indicating the type of routing behavior to enforce network-wide.
class const NetworkRoutingConfig({
  /// Enable comparison of Multi-Exit Discriminators (MED) across routes with different neighbor ASNs when using the STANDARD BGP best path selection algorithm.
  final pulumi.Input<bool?>? bgpAlwaysCompareMed,

  /// The BGP best path selection algorithm to be employed within this network for dynamic routes learned by Cloud Routers. Can be LEGACY (default) or STANDARD.
  final pulumi.Input<NetworkRoutingConfigBgpBestPathSelectionMode?>?
  bgpBestPathSelectionMode,

  /// Allows to define a preferred approach for handling inter-region cost in the selection process when using the STANDARD BGP best path selection algorithm. Can be DEFAULT or ADD_COST_TO_MED.
  final pulumi.Input<NetworkRoutingConfigBgpInterRegionCost?>?
  bgpInterRegionCost,

  /// The network-wide routing mode to use. If set to REGIONAL, this network's Cloud Routers will only advertise routes with subnets of this network in the same region as the router. If set to GLOBAL, this network's Cloud Routers will advertise routes with all subnets of this network, across regions.
  final pulumi.Input<NetworkRoutingConfigRoutingMode?>? routingMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpAlwaysCompareMed': ?bgpAlwaysCompareMed,
      'bgpBestPathSelectionMode':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkRoutingConfigBgpBestPathSelectionMode,
            String
          >(bgpBestPathSelectionMode, (value) => value.wireValue),
      'bgpInterRegionCost':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkRoutingConfigBgpInterRegionCost,
            String
          >(bgpInterRegionCost, (value) => value.wireValue),
      'routingMode':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkRoutingConfigRoutingMode,
            String
          >(routingMode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpAlwaysCompareMed: pulumi.decodeOptionalInput(
        map['bgpAlwaysCompareMed'],
        pulumi.decodeBool,
      ),
      bgpBestPathSelectionMode: pulumi.decodeEnumOptionalInput(
        map['bgpBestPathSelectionMode'],
        NetworkRoutingConfigBgpBestPathSelectionMode.fromValue,
      ),
      bgpInterRegionCost: pulumi.decodeEnumOptionalInput(
        map['bgpInterRegionCost'],
        NetworkRoutingConfigBgpInterRegionCost.fromValue,
      ),
      routingMode: pulumi.decodeEnumOptionalInput(
        map['routingMode'],
        NetworkRoutingConfigRoutingMode.fromValue,
      ),
    );
  }
}
