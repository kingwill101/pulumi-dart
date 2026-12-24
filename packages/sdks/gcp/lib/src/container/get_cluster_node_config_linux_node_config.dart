// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_config_linux_node_config_accurate_time_config.dart';
import 'get_cluster_node_config_linux_node_config_custom_node_init.dart';
import 'get_cluster_node_config_linux_node_config_hugepages_config.dart';
import 'get_cluster_node_config_linux_node_config_node_kernel_module_loading.dart';
import 'get_cluster_node_config_linux_node_config_swap_config.dart';

class const GetClusterNodeConfigLinuxNodeConfig({
  /// The settings for the accurate time configuration.
  required final pulumi.Input<
    List<GetClusterNodeConfigLinuxNodeConfigAccurateTimeConfig>
  >
  accurateTimeConfigs,

  /// cgroupMode specifies the cgroup mode to be used on the node.
  required final pulumi.Input<String> cgroupMode,

  /// The custom node init settings.
  required final pulumi.Input<
    List<GetClusterNodeConfigLinuxNodeConfigCustomNodeInit>
  >
  customNodeInits,

  /// Amounts for 2M and 1G hugepages.
  required final pulumi.Input<
    List<GetClusterNodeConfigLinuxNodeConfigHugepagesConfig>
  >
  hugepagesConfigs,

  /// The settings for kernel module loading.
  required final pulumi.Input<
    List<GetClusterNodeConfigLinuxNodeConfigNodeKernelModuleLoading>
  >
  nodeKernelModuleLoadings,

  /// Swap configuration for the node.
  required final pulumi.Input<
    List<GetClusterNodeConfigLinuxNodeConfigSwapConfig>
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
            List<GetClusterNodeConfigLinuxNodeConfigAccurateTimeConfig>,
            List<Map<String, dynamic>>
          >(
            accurateTimeConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigLinuxNodeConfigAccurateTimeConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cgroupMode': cgroupMode,
      'customNodeInits':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigLinuxNodeConfigCustomNodeInit>,
            List<Map<String, dynamic>>
          >(
            customNodeInits,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigLinuxNodeConfigCustomNodeInit,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hugepagesConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigLinuxNodeConfigHugepagesConfig>,
            List<Map<String, dynamic>>
          >(
            hugepagesConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigLinuxNodeConfigHugepagesConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nodeKernelModuleLoadings':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigLinuxNodeConfigNodeKernelModuleLoading>,
            List<Map<String, dynamic>>
          >(
            nodeKernelModuleLoadings,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigLinuxNodeConfigNodeKernelModuleLoading,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'swapConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigLinuxNodeConfigSwapConfig>,
            List<Map<String, dynamic>>
          >(
            swapConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigLinuxNodeConfigSwapConfig,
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
          GetClusterNodeConfigLinuxNodeConfigAccurateTimeConfig.fromMap,
        ),
      ),
      cgroupMode: pulumi.decodeInput(map['cgroupMode'], pulumi.decodeString),
      customNodeInits: pulumi.decodeInput(
        map['customNodeInits'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigLinuxNodeConfigCustomNodeInit.fromMap,
        ),
      ),
      hugepagesConfigs: pulumi.decodeInput(
        map['hugepagesConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigLinuxNodeConfigHugepagesConfig.fromMap,
        ),
      ),
      nodeKernelModuleLoadings: pulumi.decodeInput(
        map['nodeKernelModuleLoadings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigLinuxNodeConfigNodeKernelModuleLoading.fromMap,
        ),
      ),
      swapConfigs: pulumi.decodeInput(
        map['swapConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigLinuxNodeConfigSwapConfig.fromMap,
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
