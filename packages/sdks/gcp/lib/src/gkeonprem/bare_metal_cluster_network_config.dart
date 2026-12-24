// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_cluster_network_config_island_mode_cidr.dart';
import 'bare_metal_cluster_network_config_multiple_network_interfaces_config.dart';
import 'bare_metal_cluster_network_config_sr_iov_config.dart';

class const BareMetalClusterNetworkConfig({
  /// Enables the use of advanced Anthos networking features, such as Bundled
  /// Load Balancing with BGP or the egress NAT gateway.
  /// Setting configuration for advanced networking features will automatically
  /// set this flag.
  final pulumi.Input<bool?>? advancedNetworking,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<BareMetalClusterNetworkConfigIslandModeCidr?>?
  islandModeCidr,

  /// Configuration for multiple network interfaces.
  /// Structure is documented below.
  final pulumi.Input<
    BareMetalClusterNetworkConfigMultipleNetworkInterfacesConfig?
  >?
  multipleNetworkInterfacesConfig,

  /// Configuration for SR-IOV.
  /// Structure is documented below.
  final pulumi.Input<BareMetalClusterNetworkConfigSrIovConfig?>? srIovConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedNetworking': ?advancedNetworking,
      'islandModeCidr':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalClusterNetworkConfigIslandModeCidr,
            Map<String, dynamic>
          >(islandModeCidr, (value) => value.toMap()),
      'multipleNetworkInterfacesConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalClusterNetworkConfigMultipleNetworkInterfacesConfig,
            Map<String, dynamic>
          >(multipleNetworkInterfacesConfig, (value) => value.toMap()),
      'srIovConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalClusterNetworkConfigSrIovConfig,
            Map<String, dynamic>
          >(srIovConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedNetworking: pulumi.decodeOptionalInput(
        map['advancedNetworking'],
        pulumi.decodeBool,
      ),
      islandModeCidr: pulumi.decodeOptionalObjectInput(
        map['islandModeCidr'],
        BareMetalClusterNetworkConfigIslandModeCidr.fromMap,
      ),
      multipleNetworkInterfacesConfig: pulumi.decodeOptionalObjectInput(
        map['multipleNetworkInterfacesConfig'],
        BareMetalClusterNetworkConfigMultipleNetworkInterfacesConfig.fromMap,
      ),
      srIovConfig: pulumi.decodeOptionalObjectInput(
        map['srIovConfig'],
        BareMetalClusterNetworkConfigSrIovConfig.fromMap,
      ),
    );
  }
}
