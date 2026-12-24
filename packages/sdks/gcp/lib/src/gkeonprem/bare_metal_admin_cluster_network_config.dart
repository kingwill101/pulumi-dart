// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_admin_cluster_network_config_island_mode_cidr.dart';
import 'bare_metal_admin_cluster_network_config_multiple_network_interfaces_config.dart';

class const BareMetalAdminClusterNetworkConfig({
  /// Enables the use of advanced Anthos networking features.
  final pulumi.Input<bool?>? advancedNetworking,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<BareMetalAdminClusterNetworkConfigIslandModeCidr?>?
  islandModeCidr,

  /// Configuration for multiple network interfaces.
  /// Structure is documented below.
  final pulumi.Input<
    BareMetalAdminClusterNetworkConfigMultipleNetworkInterfacesConfig?
  >?
  multipleNetworkInterfacesConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedNetworking': ?advancedNetworking,
      'islandModeCidr':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminClusterNetworkConfigIslandModeCidr,
            Map<String, dynamic>
          >(islandModeCidr, (value) => value.toMap()),
      'multipleNetworkInterfacesConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminClusterNetworkConfigMultipleNetworkInterfacesConfig,
            Map<String, dynamic>
          >(multipleNetworkInterfacesConfig, (value) => value.toMap()),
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
        BareMetalAdminClusterNetworkConfigIslandModeCidr.fromMap,
      ),
      multipleNetworkInterfacesConfig: pulumi.decodeOptionalObjectInput(
        map['multipleNetworkInterfacesConfig'],
        BareMetalAdminClusterNetworkConfigMultipleNetworkInterfacesConfig
            .fromMap,
      ),
    );
  }
}
