// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_api_server_argument.dart';
import 'bare_metal_control_plane_node_pool_config.dart';

/// Specifies the control plane configuration.
class const BareMetalControlPlaneConfig({
  /// Customizes the default API server args. Only a subset of customized flags are supported. For the exact format, refer to the [API server documentation](https://kubernetes.io/docs/reference/command-line-tools-reference/kube-apiserver/).
  final pulumi.Input<List<BareMetalApiServerArgument>?>? apiServerArgs,

  /// Configures the node pool running the control plane.
  required final pulumi.Input<BareMetalControlPlaneNodePoolConfig>
  controlPlaneNodePoolConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiServerArgs':
          ?pulumi.Input.mapOptionalInputValue<
            List<BareMetalApiServerArgument>,
            List<Map<String, dynamic>>
          >(
            apiServerArgs,
            (value) =>
                pulumi.Input.encodeList<
                  BareMetalApiServerArgument,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'controlPlaneNodePoolConfig':
          pulumi.Input.mapInputValue<
            BareMetalControlPlaneNodePoolConfig,
            Map<String, dynamic>
          >(controlPlaneNodePoolConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiServerArgs: pulumi.decodeOptionalInput(
        map['apiServerArgs'],
        (value) =>
            pulumi.decodeObjectList(value, BareMetalApiServerArgument.fromMap),
      ),
      controlPlaneNodePoolConfig: pulumi.decodeObjectInput(
        map['controlPlaneNodePoolConfig'],
        BareMetalControlPlaneNodePoolConfig.fromMap,
      ),
    );
  }
}
