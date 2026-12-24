// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_pool_node_config_linux_node_config_accurate_time_config.dart';
import 'get_cluster_node_pool_node_config_linux_node_config_custom_node_init.dart';
import 'get_cluster_node_pool_node_config_linux_node_config_hugepages_config.dart';
import 'get_cluster_node_pool_node_config_linux_node_config_node_kernel_module_loading.dart';
import 'get_cluster_node_pool_node_config_linux_node_config_swap_config.dart';

class const GetClusterNodePoolNodeConfigLinuxNodeConfig({
  /// The settings for the accurate time configuration.
  required final pulumi.Input<
    List<GetClusterNodePoolNodeConfigLinuxNodeConfigAccurateTimeConfig>
  >
  accurateTimeConfigs,

  /// cgroupMode specifies the cgroup mode to be used on the node.
  required final pulumi.Input<String> cgroupMode,

  /// The custom node init settings.
  required final pulumi.Input<
    List<GetClusterNodePoolNodeConfigLinuxNodeConfigCustomNodeInit>
  >
  customNodeInits,

  /// Amounts for 2M and 1G hugepages.
  required final pulumi.Input<
    List<GetClusterNodePoolNodeConfigLinuxNodeConfigHugepagesConfig>
  >
  hugepagesConfigs,

  /// The settings for kernel module loading.
  required final pulumi.Input<
    List<GetClusterNodePoolNodeConfigLinuxNodeConfigNodeKernelModuleLoading>
  >
  nodeKernelModuleLoadings,

  /// Swap configuration for the node.
  required final pulumi.Input<
    List<GetClusterNodePoolNodeConfigLinuxNodeConfigSwapConfig>
  >
  swapConfigs,

  /// The Linux kernel parameters to be applied to the nodes and all pods running on the nodes.
  required final pulumi.Input<Map<String, String>> sysctls,

  /// The Linux kernel transparent hugepage defrag setting.
  required final pulumi.Input<String> transparentHugepageDefrag,

  /// The Linux kernel transparent hugepage setting.
  required final pulumi.Input<String> transparentHugepageEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accurateTimeConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolNodeConfigLinuxNodeConfigAccurateTimeConfig>,
            List<Map<String, dynamic>>
          >(
            accurateTimeConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigLinuxNodeConfigAccurateTimeConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cgroupMode': cgroupMode,
      'customNodeInits':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolNodeConfigLinuxNodeConfigCustomNodeInit>,
            List<Map<String, dynamic>>
          >(
            customNodeInits,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigLinuxNodeConfigCustomNodeInit,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hugepagesConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolNodeConfigLinuxNodeConfigHugepagesConfig>,
            List<Map<String, dynamic>>
          >(
            hugepagesConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigLinuxNodeConfigHugepagesConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nodeKernelModuleLoadings':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolNodeConfigLinuxNodeConfigNodeKernelModuleLoading
            >,
            List<Map<String, dynamic>>
          >(
            nodeKernelModuleLoadings,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigLinuxNodeConfigNodeKernelModuleLoading,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'swapConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolNodeConfigLinuxNodeConfigSwapConfig>,
            List<Map<String, dynamic>>
          >(
            swapConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigLinuxNodeConfigSwapConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sysctls': sysctls,
      'transparentHugepageDefrag': transparentHugepageDefrag,
      'transparentHugepageEnabled': transparentHugepageEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accurateTimeConfigs: pulumi.decodeInput(
        map['accurateTimeConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigLinuxNodeConfigAccurateTimeConfig.fromMap,
        ),
      ),
      cgroupMode: pulumi.decodeInput(map['cgroupMode'], pulumi.decodeString),
      customNodeInits: pulumi.decodeInput(
        map['customNodeInits'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigLinuxNodeConfigCustomNodeInit.fromMap,
        ),
      ),
      hugepagesConfigs: pulumi.decodeInput(
        map['hugepagesConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigLinuxNodeConfigHugepagesConfig.fromMap,
        ),
      ),
      nodeKernelModuleLoadings: pulumi.decodeInput(
        map['nodeKernelModuleLoadings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigLinuxNodeConfigNodeKernelModuleLoading
              .fromMap,
        ),
      ),
      swapConfigs: pulumi.decodeInput(
        map['swapConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigLinuxNodeConfigSwapConfig.fromMap,
        ),
      ),
      sysctls: pulumi.decodeInput(
        map['sysctls'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transparentHugepageDefrag: pulumi.decodeInput(
        map['transparentHugepageDefrag'],
        pulumi.decodeString,
      ),
      transparentHugepageEnabled: pulumi.decodeInput(
        map['transparentHugepageEnabled'],
        pulumi.decodeString,
      ),
    );
  }
}
