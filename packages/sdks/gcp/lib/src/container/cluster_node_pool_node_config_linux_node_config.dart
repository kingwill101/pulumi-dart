// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_node_pool_node_config_linux_node_config_accurate_time_config.dart';
import 'cluster_node_pool_node_config_linux_node_config_custom_node_init.dart';
import 'cluster_node_pool_node_config_linux_node_config_hugepages_config.dart';
import 'cluster_node_pool_node_config_linux_node_config_node_kernel_module_loading.dart';
import 'cluster_node_pool_node_config_linux_node_config_swap_config.dart';

class const ClusterNodePoolNodeConfigLinuxNodeConfig({
  /// Accurate time configuration for the node. Structure is documented below.
  final pulumi.Input<
    ClusterNodePoolNodeConfigLinuxNodeConfigAccurateTimeConfig?
  >?
  accurateTimeConfig,

  /// Possible cgroup modes that can be used.
  /// Accepted values are:
  /// * `CGROUP_MODE_UNSPECIFIED`: CGROUP_MODE_UNSPECIFIED is when unspecified cgroup configuration is used. The default for the GKE node OS image will be used.
  /// * `CGROUP_MODE_V1`: CGROUP_MODE_V1 specifies to use cgroupv1 for the cgroup configuration on the node image.
  /// * `CGROUP_MODE_V2`: CGROUP_MODE_V2 specifies to use cgroupv2 for the cgroup configuration on the node image.
  final pulumi.Input<String?>? cgroupMode,

  /// Custom node init settings. Structure is documented below.
  final pulumi.Input<ClusterNodePoolNodeConfigLinuxNodeConfigCustomNodeInit?>?
  customNodeInit,

  /// Amounts for 2M and 1G hugepages. Structure is documented below.
  final pulumi.Input<ClusterNodePoolNodeConfigLinuxNodeConfigHugepagesConfig?>?
  hugepagesConfig,

  /// Settings for kernel module loading. Structure is documented below.
  final pulumi.Input<
    ClusterNodePoolNodeConfigLinuxNodeConfigNodeKernelModuleLoading?
  >?
  nodeKernelModuleLoading,

  /// Swap configuration for the node. Structure is documented below.
  final pulumi.Input<ClusterNodePoolNodeConfigLinuxNodeConfigSwapConfig?>?
  swapConfig,

  /// The Linux kernel parameters to be applied to the nodes
  /// and all pods running on the nodes. Specified as a map from the key, such as
  /// `net.core.wmem_max`, to a string value. Currently supported attributes can be found [here](https://cloud.google.com/sdk/gcloud/reference/beta/container/node-pools/create#--system-config-from-file).
  /// Note that validations happen all server side. All attributes are optional.
  final pulumi.Input<Map<String, String>?>? sysctls,

  /// The Linux kernel transparent hugepage defrag setting.
  /// Accepted values are:
  /// * `TRANSPARENT_HUGEPAGE_DEFRAG_ALWAYS`: An application requesting THP will stall on allocation failure and directly reclaim pages and compact memory in an effort to allocate a THP immediately.
  /// * `TRANSPARENT_HUGEPAGE_DEFRAG_DEFER`: An application will wake kswapd in the background to reclaim pages and wake kcompactd to compact memory so that THP is available in the near future. It is the responsibility of khugepaged to then install the THP pages later.
  /// * `TRANSPARENT_HUGEPAGE_DEFRAG_DEFER_WITH_MADVISE`: An application will enter direct reclaim and compaction like always, but only for regions that have used madvise(MADV_HUGEPAGE); all other regions will wake kswapd in the background to reclaim pages and wake kcompactd to compact memory so that THP is available in the near future.
  /// * `TRANSPARENT_HUGEPAGE_DEFRAG_MADVISE`: An application will enter direct reclaim and compaction like always, but only for regions that have used madvise(MADV_HUGEPAGE); all other regions will wake kswapd in the background to reclaim pages and wake kcompactd to compact memory so that THP is available in the near future.
  /// * `TRANSPARENT_HUGEPAGE_DEFRAG_NEVER`: An application will never enter direct reclaim or compaction.
  /// * `TRANSPARENT_HUGEPAGE_DEFRAG_UNSPECIFIED`: Default value. GKE will not modify the kernel configuration.
  final pulumi.Input<String?>? transparentHugepageDefrag,

  /// The Linux kernel transparent hugepage setting.
  /// Accepted values are:
  /// * `TRANSPARENT_HUGEPAGE_ENABLED_ALWAYS`: Transparent hugepage is enabled system wide.
  /// * `TRANSPARENT_HUGEPAGE_ENABLED_MADVISE`: Transparent hugepage is enabled inside MADV_HUGEPAGE regions. This is the default kernel configuration.
  /// * `TRANSPARENT_HUGEPAGE_ENABLED_NEVER`: Transparent hugepage is disabled.
  /// * `TRANSPARENT_HUGEPAGE_ENABLED_UNSPECIFIED`: Default value. GKE will not modify the kernel configuration.
  final pulumi.Input<String?>? transparentHugepageEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accurateTimeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodePoolNodeConfigLinuxNodeConfigAccurateTimeConfig,
            Map<String, dynamic>
          >(accurateTimeConfig, (value) => value.toMap()),
      'cgroupMode': ?cgroupMode,
      'customNodeInit':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodePoolNodeConfigLinuxNodeConfigCustomNodeInit,
            Map<String, dynamic>
          >(customNodeInit, (value) => value.toMap()),
      'hugepagesConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodePoolNodeConfigLinuxNodeConfigHugepagesConfig,
            Map<String, dynamic>
          >(hugepagesConfig, (value) => value.toMap()),
      'nodeKernelModuleLoading':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodePoolNodeConfigLinuxNodeConfigNodeKernelModuleLoading,
            Map<String, dynamic>
          >(nodeKernelModuleLoading, (value) => value.toMap()),
      'swapConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodePoolNodeConfigLinuxNodeConfigSwapConfig,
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
        ClusterNodePoolNodeConfigLinuxNodeConfigAccurateTimeConfig.fromMap,
      ),
      cgroupMode: pulumi.decodeOptionalInput(
        map['cgroupMode'],
        pulumi.decodeString,
      ),
      customNodeInit: pulumi.decodeOptionalObjectInput(
        map['customNodeInit'],
        ClusterNodePoolNodeConfigLinuxNodeConfigCustomNodeInit.fromMap,
      ),
      hugepagesConfig: pulumi.decodeOptionalObjectInput(
        map['hugepagesConfig'],
        ClusterNodePoolNodeConfigLinuxNodeConfigHugepagesConfig.fromMap,
      ),
      nodeKernelModuleLoading: pulumi.decodeOptionalObjectInput(
        map['nodeKernelModuleLoading'],
        ClusterNodePoolNodeConfigLinuxNodeConfigNodeKernelModuleLoading.fromMap,
      ),
      swapConfig: pulumi.decodeOptionalObjectInput(
        map['swapConfig'],
        ClusterNodePoolNodeConfigLinuxNodeConfigSwapConfig.fromMap,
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
