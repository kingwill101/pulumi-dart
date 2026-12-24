// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_admin_api_server_argument_response.dart';
import 'bare_metal_admin_control_plane_node_pool_config_response.dart';

/// BareMetalAdminControlPlaneConfig specifies the control plane configuration.
class const BareMetalAdminControlPlaneConfigResponse({
  /// Customizes the default API server args. Only a subset of customized flags are supported. Please refer to the API server documentation below to know the exact format: https://kubernetes.io/docs/reference/command-line-tools-reference/kube-apiserver/
  required final pulumi.Input<List<BareMetalAdminApiServerArgumentResponse>>
  apiServerArgs,

  /// Configures the node pool running the control plane. If specified the corresponding NodePool will be created for the cluster's control plane. The NodePool will have the same name and namespace as the cluster.
  required final pulumi.Input<BareMetalAdminControlPlaneNodePoolConfigResponse>
  controlPlaneNodePoolConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiServerArgs':
          pulumi.Input.mapInputValue<
            List<BareMetalAdminApiServerArgumentResponse>,
            List<Map<String, dynamic>>
          >(
            apiServerArgs,
            (value) =>
                pulumi.Input.encodeList<
                  BareMetalAdminApiServerArgumentResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'controlPlaneNodePoolConfig':
          pulumi.Input.mapInputValue<
            BareMetalAdminControlPlaneNodePoolConfigResponse,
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
          BareMetalAdminApiServerArgumentResponse.fromMap,
        ),
      ),
      controlPlaneNodePoolConfig: pulumi.decodeObjectInput(
        map['controlPlaneNodePoolConfig'],
        BareMetalAdminControlPlaneNodePoolConfigResponse.fromMap,
      ),
    );
  }
}
