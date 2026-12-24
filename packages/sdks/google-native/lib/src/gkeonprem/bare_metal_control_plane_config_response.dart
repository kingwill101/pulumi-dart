// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_api_server_argument_response.dart';
import 'bare_metal_control_plane_node_pool_config_response.dart';

/// Specifies the control plane configuration.
class const BareMetalControlPlaneConfigResponse({
  /// Customizes the default API server args. Only a subset of customized flags are supported. For the exact format, refer to the [API server documentation](https://kubernetes.io/docs/reference/command-line-tools-reference/kube-apiserver/).
  required final pulumi.Input<List<BareMetalApiServerArgumentResponse>>
  apiServerArgs,

  /// Configures the node pool running the control plane.
  required final pulumi.Input<BareMetalControlPlaneNodePoolConfigResponse>
  controlPlaneNodePoolConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiServerArgs':
          pulumi.Input.mapInputValue<
            List<BareMetalApiServerArgumentResponse>,
            List<Map<String, dynamic>>
          >(
            apiServerArgs,
            (value) =>
                pulumi.Input.encodeList<
                  BareMetalApiServerArgumentResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'controlPlaneNodePoolConfig':
          pulumi.Input.mapInputValue<
            BareMetalControlPlaneNodePoolConfigResponse,
            Map<String, dynamic>
          >(controlPlaneNodePoolConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiServerArgs: pulumi.decodeInput(
        map['apiServerArgs'],
        (value) => pulumi.decodeObjectList(
          value,
          BareMetalApiServerArgumentResponse.fromMap,
        ),
      ),
      controlPlaneNodePoolConfig: pulumi.decodeObjectInput(
        map['controlPlaneNodePoolConfig'],
        BareMetalControlPlaneNodePoolConfigResponse.fromMap,
      ),
    );
  }
}
