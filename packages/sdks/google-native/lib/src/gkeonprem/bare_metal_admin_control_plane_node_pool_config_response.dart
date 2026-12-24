// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_node_pool_config_response.dart';

/// BareMetalAdminControlPlaneNodePoolConfig specifies the control plane node pool configuration. We have a control plane specific node pool config so that we can flexible about supporting control plane specific fields in the future.
class const BareMetalAdminControlPlaneNodePoolConfigResponse({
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
