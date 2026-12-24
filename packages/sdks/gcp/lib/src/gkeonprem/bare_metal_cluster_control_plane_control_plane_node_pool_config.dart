// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_cluster_control_plane_control_plane_node_pool_config_node_pool_config.dart';

class const BareMetalClusterControlPlaneControlPlaneNodePoolConfig({
  /// The generic configuration for a node pool running the control plane.
  /// Structure is documented below.
  required final pulumi.Input<
    BareMetalClusterControlPlaneControlPlaneNodePoolConfigNodePoolConfig
  >
  nodePoolConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodePoolConfig':
          pulumi.Input.mapInputValue<
            BareMetalClusterControlPlaneControlPlaneNodePoolConfigNodePoolConfig,
            Map<String, dynamic>
          >(nodePoolConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodePoolConfig: pulumi.decodeObjectInput(
        map['nodePoolConfig'],
        BareMetalClusterControlPlaneControlPlaneNodePoolConfigNodePoolConfig
            .fromMap,
      ),
    );
  }
}
