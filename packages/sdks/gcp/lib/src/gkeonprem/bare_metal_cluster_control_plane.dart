// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_cluster_control_plane_api_server_arg.dart';
import 'bare_metal_cluster_control_plane_control_plane_node_pool_config.dart';

class const BareMetalClusterControlPlane({
  /// Customizes the default API server args. Only a subset of
  /// customized flags are supported. Please refer to the API server
  /// documentation below to know the exact format:
  /// https://kubernetes.io/docs/reference/command-line-tools-reference/kube-apiserver/
  /// Structure is documented below.
  final pulumi.Input<List<BareMetalClusterControlPlaneApiServerArg>?>?
  apiServerArgs,

  /// Configures the node pool running the control plane. If specified the corresponding NodePool will be created for the cluster's control plane. The NodePool will have the same name and namespace as the cluster.
  /// Structure is documented below.
  required final pulumi.Input<
    BareMetalClusterControlPlaneControlPlaneNodePoolConfig
  >
  controlPlaneNodePoolConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiServerArgs':
          ?pulumi.Input.mapOptionalInputValue<
            List<BareMetalClusterControlPlaneApiServerArg>,
            List<Map<String, dynamic>>
          >(
            apiServerArgs,
            (value) =>
                pulumi.Input.encodeList<
                  BareMetalClusterControlPlaneApiServerArg,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'controlPlaneNodePoolConfig':
          pulumi.Input.mapInputValue<
            BareMetalClusterControlPlaneControlPlaneNodePoolConfig,
            Map<String, dynamic>
          >(controlPlaneNodePoolConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiServerArgs: pulumi.decodeOptionalInput(
        map['apiServerArgs'],
        (value) => pulumi.decodeObjectList(
          value,
          BareMetalClusterControlPlaneApiServerArg.fromMap,
        ),
      ),
      controlPlaneNodePoolConfig: pulumi.decodeObjectInput(
        map['controlPlaneNodePoolConfig'],
        BareMetalClusterControlPlaneControlPlaneNodePoolConfig.fromMap,
      ),
    );
  }
}
