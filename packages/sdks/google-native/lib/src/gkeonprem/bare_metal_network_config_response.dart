// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_island_mode_cidr_config_response.dart';
import 'bare_metal_multiple_network_interfaces_config_response.dart';
import 'bare_metal_sr_iov_config_response.dart';

/// Specifies the cluster network configuration.
class const BareMetalNetworkConfigResponse({
  /// Enables the use of advanced Anthos networking features, such as Bundled Load Balancing with BGP or the egress NAT gateway. Setting configuration for advanced networking features will automatically set this flag.
  required final pulumi.Input<bool> advancedNetworking,

  /// Configuration for island mode CIDR. In an island-mode network, nodes have unique IP addresses, but pods don't have unique addresses across clusters. This doesn't cause problems because pods in one cluster never directly communicate with pods in another cluster. Instead, there are gateways that mediate between a pod in one cluster and a pod in another cluster.
  required final pulumi.Input<BareMetalIslandModeCidrConfigResponse>
  islandModeCidr,

  /// Configuration for multiple network interfaces.
  required final pulumi.Input<BareMetalMultipleNetworkInterfacesConfigResponse>
  multipleNetworkInterfacesConfig,

  /// Configuration for SR-IOV.
  required final pulumi.Input<BareMetalSrIovConfigResponse> srIovConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedNetworking': advancedNetworking,
      'islandModeCidr':
          pulumi.Input.mapInputValue<
            BareMetalIslandModeCidrConfigResponse,
            Map<String, dynamic>
          >(islandModeCidr, (value) => value.toMap()),
      'multipleNetworkInterfacesConfig':
          pulumi.Input.mapInputValue<
            BareMetalMultipleNetworkInterfacesConfigResponse,
            Map<String, dynamic>
          >(multipleNetworkInterfacesConfig, (value) => value.toMap()),
      'srIovConfig':
          pulumi.Input.mapInputValue<
            BareMetalSrIovConfigResponse,
            Map<String, dynamic>
          >(srIovConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedNetworking: pulumi.decodeInput(
        map['advancedNetworking'],
        pulumi.decodeBool,
      ),
      islandModeCidr: pulumi.decodeObjectInput(
        map['islandModeCidr'],
        BareMetalIslandModeCidrConfigResponse.fromMap,
      ),
      multipleNetworkInterfacesConfig: pulumi.decodeObjectInput(
        map['multipleNetworkInterfacesConfig'],
        BareMetalMultipleNetworkInterfacesConfigResponse.fromMap,
      ),
      srIovConfig: pulumi.decodeObjectInput(
        map['srIovConfig'],
        BareMetalSrIovConfigResponse.fromMap,
      ),
    );
  }
}
