// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_pool_default_node_config_default_containerd_config.dart';
import 'get_cluster_node_pool_default_node_config_default_gcfs_config.dart';

class const GetClusterNodePoolDefaultNodeConfigDefault({
  /// Parameters for containerd configuration.
  required final pulumi.Input<
    List<GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfig>
  >
  containerdConfigs,

  /// GCFS configuration for this node.
  required final pulumi.Input<
    List<GetClusterNodePoolDefaultNodeConfigDefaultGcfsConfig>
  >
  gcfsConfigs,

  /// Controls whether the kubelet read-only port is enabled. It is strongly recommended to set this to `FALSE`. Possible values: `TRUE`, `FALSE`.
  required final pulumi.Input<String> insecureKubeletReadonlyPortEnabled,

  /// Type of logging agent that is used as the default value for node pools in the cluster. Valid values include DEFAULT and MAX_THROUGHPUT.
  required final pulumi.Input<String> loggingVariant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerdConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfig>,
            List<Map<String, dynamic>>
          >(
            containerdConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gcfsConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolDefaultNodeConfigDefaultGcfsConfig>,
            List<Map<String, dynamic>>
          >(
            gcfsConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolDefaultNodeConfigDefaultGcfsConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'insecureKubeletReadonlyPortEnabled': insecureKubeletReadonlyPortEnabled,
      'loggingVariant': loggingVariant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerdConfigs: pulumi.decodeInput(
        map['containerdConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfig.fromMap,
        ),
      ),
      gcfsConfigs: pulumi.decodeInput(
        map['gcfsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolDefaultNodeConfigDefaultGcfsConfig.fromMap,
        ),
      ),
      insecureKubeletReadonlyPortEnabled: pulumi.decodeInput(
        map['insecureKubeletReadonlyPortEnabled'],
        pulumi.decodeString,
      ),
      loggingVariant: pulumi.decodeInput(
        map['loggingVariant'],
        pulumi.decodeString,
      ),
    );
  }
}
