// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_pool_node_config_linux_node_config_accurate_time_config.dart';
import 'node_pool_node_config_linux_node_config_custom_node_init.dart';
import 'node_pool_node_config_linux_node_config_hugepages_config.dart';
import 'node_pool_node_config_linux_node_config_node_kernel_module_loading.dart';
import 'node_pool_node_config_linux_node_config_swap_config.dart';

class const NodePoolNodeConfigLinuxNodeConfig({
  /// The settings for the accurate time configuration.
  final pulumi.Input<NodePoolNodeConfigLinuxNodeConfigAccurateTimeConfig?>?
  accurateTimeConfig,

  /// cgroupMode specifies the cgroup mode to be used on the node.
  final pulumi.Input<String?>? cgroupMode,

  /// The custom node init settings.
  final pulumi.Input<NodePoolNodeConfigLinuxNodeConfigCustomNodeInit?>?
  customNodeInit,

  /// Amounts for 2M and 1G hugepages.
  final pulumi.Input<NodePoolNodeConfigLinuxNodeConfigHugepagesConfig?>?
  hugepagesConfig,

  /// The settings for kernel module loading.
  final pulumi.Input<NodePoolNodeConfigLinuxNodeConfigNodeKernelModuleLoading?>?
  nodeKernelModuleLoading,

  /// Swap configuration for the node.
  final pulumi.Input<NodePoolNodeConfigLinuxNodeConfigSwapConfig?>? swapConfig,

  /// The Linux kernel parameters to be applied to the nodes and all pods running on the nodes.
  final pulumi.Input<Map<String, String>?>? sysctls,

  /// The Linux kernel transparent hugepage defrag setting.
  final pulumi.Input<String?>? transparentHugepageDefrag,

  /// The Linux kernel transparent hugepage setting.
  final pulumi.Input<String?>? transparentHugepageEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accurateTimeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolNodeConfigLinuxNodeConfigAccurateTimeConfig,
            Map<String, dynamic>
          >(accurateTimeConfig, (value) => value.toMap()),
      'cgroupMode': ?cgroupMode,
      'customNodeInit':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolNodeConfigLinuxNodeConfigCustomNodeInit,
            Map<String, dynamic>
          >(customNodeInit, (value) => value.toMap()),
      'hugepagesConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolNodeConfigLinuxNodeConfigHugepagesConfig,
            Map<String, dynamic>
          >(hugepagesConfig, (value) => value.toMap()),
      'nodeKernelModuleLoading':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolNodeConfigLinuxNodeConfigNodeKernelModuleLoading,
            Map<String, dynamic>
          >(nodeKernelModuleLoading, (value) => value.toMap()),
      'swapConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolNodeConfigLinuxNodeConfigSwapConfig,
            Map<String, dynamic>
          >(swapConfig, (value) => value.toMap()),
      'sysctls': ?sysctls,
      'transparentHugepageDefrag': ?transparentHugepageDefrag,
      'transparentHugepageEnabled': ?transparentHugepageEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accurateTimeConfig: pulumi.decodeOptionalObjectInput(
        map['accurateTimeConfig'],
        NodePoolNodeConfigLinuxNodeConfigAccurateTimeConfig.fromMap,
      ),
      cgroupMode: pulumi.decodeOptionalInput(
        map['cgroupMode'],
        pulumi.decodeString,
      ),
      customNodeInit: pulumi.decodeOptionalObjectInput(
        map['customNodeInit'],
        NodePoolNodeConfigLinuxNodeConfigCustomNodeInit.fromMap,
      ),
      hugepagesConfig: pulumi.decodeOptionalObjectInput(
        map['hugepagesConfig'],
        NodePoolNodeConfigLinuxNodeConfigHugepagesConfig.fromMap,
      ),
      nodeKernelModuleLoading: pulumi.decodeOptionalObjectInput(
        map['nodeKernelModuleLoading'],
        NodePoolNodeConfigLinuxNodeConfigNodeKernelModuleLoading.fromMap,
      ),
      swapConfig: pulumi.decodeOptionalObjectInput(
        map['swapConfig'],
        NodePoolNodeConfigLinuxNodeConfigSwapConfig.fromMap,
      ),
      sysctls: pulumi.decodeOptionalInput(
        map['sysctls'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transparentHugepageDefrag: pulumi.decodeOptionalInput(
        map['transparentHugepageDefrag'],
        pulumi.decodeString,
      ),
      transparentHugepageEnabled: pulumi.decodeOptionalInput(
        map['transparentHugepageEnabled'],
        pulumi.decodeString,
      ),
    );
  }
}
