// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_node_pool_config.dart';

/// Specifies the control plane node pool configuration.
class const BareMetalControlPlaneNodePoolConfig({
  /// The generic configuration for a node pool running the control plane.
  required final pulumi.Input<BareMetalNodePoolConfig> nodePoolConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodePoolConfig':
          pulumi.Input.mapInputValue<
            BareMetalNodePoolConfig,
            Map<String, dynamic>
          >(nodePoolConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodePoolConfig: pulumi.decodeObjectInput(
        map['nodePoolConfig'],
        BareMetalNodePoolConfig.fromMap,
      ),
    );
  }
}
