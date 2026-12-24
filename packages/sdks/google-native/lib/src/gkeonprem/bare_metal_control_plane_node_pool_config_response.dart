// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_node_pool_config_response.dart';

/// Specifies the control plane node pool configuration.
class const BareMetalControlPlaneNodePoolConfigResponse({
  /// The generic configuration for a node pool running the control plane.
  required final pulumi.Input<BareMetalNodePoolConfigResponse> nodePoolConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodePoolConfig':
          pulumi.Input.mapInputValue<
            BareMetalNodePoolConfigResponse,
            Map<String, dynamic>
          >(nodePoolConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodePoolConfig: pulumi.decodeObjectInput(
        map['nodePoolConfig'],
        BareMetalNodePoolConfigResponse.fromMap,
      ),
    );
  }
}
