// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_pool_node_config_kubelet_config_crash_loop_back_off.dart';
import 'node_pool_node_config_kubelet_config_eviction_minimum_reclaim.dart';
import 'node_pool_node_config_kubelet_config_eviction_soft.dart';
import 'node_pool_node_config_kubelet_config_eviction_soft_grace_period.dart';
import 'node_pool_node_config_kubelet_config_memory_manager.dart';
import 'node_pool_node_config_kubelet_config_topology_manager.dart';

class const NodePoolNodeConfigKubeletConfig({
  /// Defines a comma-separated allowlist of unsafe sysctls or sysctl patterns which can be set on the Pods.
  final pulumi.Input<List<String>?>? allowedUnsafeSysctls,

  /// Defines the maximum number of container log files that can be present for a container.
  final pulumi.Input<int?>? containerLogMaxFiles,

  /// Defines the maximum size of the container log file before it is rotated.
  final pulumi.Input<String?>? containerLogMaxSize,

  /// Enable CPU CFS quota enforcement for containers that specify CPU limits.
  final pulumi.Input<bool?>? cpuCfsQuota,

  /// Set the CPU CFS quota period value 'cpu.cfs_period_us'.
  final pulumi.Input<String?>? cpuCfsQuotaPeriod,

  /// Control the CPU management policy on the node.
  final pulumi.Input<String?>? cpuManagerPolicy,

  /// Contains configuration options to modify node-level parameters for container restart behavior.
  final pulumi.Input<NodePoolNodeConfigKubeletConfigCrashLoopBackOff?>?
  crashLoopBackOff,

  /// Defines the maximum allowed grace period (in seconds) to use when terminating pods in response to a soft eviction threshold being met.
  final pulumi.Input<int?>? evictionMaxPodGracePeriodSeconds,

  /// Defines a map of signal names to percentage that defines minimum reclaims. It describes the minimum amount of a given resource the kubelet will reclaim when performing a pod eviction.
  final pulumi.Input<NodePoolNodeConfigKubeletConfigEvictionMinimumReclaim?>?
  evictionMinimumReclaim,

  /// Defines a map of signal names to quantities or percentage that defines soft eviction thresholds.
  final pulumi.Input<NodePoolNodeConfigKubeletConfigEvictionSoft?>?
  evictionSoft,

  /// Defines a map of signal names to durations that defines grace periods for soft eviction thresholds. Each soft eviction threshold must have a corresponding grace period.
  final pulumi.Input<NodePoolNodeConfigKubeletConfigEvictionSoftGracePeriod?>?
  evictionSoftGracePeriod,

  /// Defines the percent of disk usage after which image garbage collection is always run.
  final pulumi.Input<int?>? imageGcHighThresholdPercent,

  /// Defines the percent of disk usage before which image garbage collection is never run. Lowest disk usage to garbage collect to.
  final pulumi.Input<int?>? imageGcLowThresholdPercent,

  /// Defines the maximum age an image can be unused before it is garbage collected.
  final pulumi.Input<String?>? imageMaximumGcAge,

  /// Defines the minimum age for an unused image before it is garbage collected.
  final pulumi.Input<String?>? imageMinimumGcAge,

  /// Controls whether the kubelet read-only port is enabled. It is strongly recommended to set this to `FALSE`. Possible values: `TRUE`, `FALSE`.
  final pulumi.Input<String?>? insecureKubeletReadonlyPortEnabled,

  /// Set the maximum number of image pulls in parallel.
  final pulumi.Input<int?>? maxParallelImagePulls,

  /// Configuration for the Memory Manager on the node. The memory manager optimizes memory and hugepages allocation for pods, especially those in the Guaranteed QoS class, by influencing NUMA affinity.
  final pulumi.Input<NodePoolNodeConfigKubeletConfigMemoryManager?>?
  memoryManager,

  /// Controls the maximum number of processes allowed to run in a pod.
  final pulumi.Input<int?>? podPidsLimit,

  /// Controls the portion of total grace period (in seconds) that is specifically reserved for terminating critical pods.
  final pulumi.Input<int?>? shutdownGracePeriodCriticalPodsSeconds,

  /// Controls the total duration of time (in seconds) the node delays shutdown.
  final pulumi.Input<int?>? shutdownGracePeriodSeconds,

  /// Defines whether to enable single process OOM killer.
  final pulumi.Input<bool?>? singleProcessOomKill,

  /// Configuration for the Topology Manager on the node. The Topology Manager aligns CPU, memory, and device resources on a node to optimize performance, especially for NUMA-aware workloads, by ensuring resource co-location.
  final pulumi.Input<NodePoolNodeConfigKubeletConfigTopologyManager?>?
  topologyManager,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedUnsafeSysctls': ?allowedUnsafeSysctls,
      'containerLogMaxFiles': ?containerLogMaxFiles,
      'containerLogMaxSize': ?containerLogMaxSize,
      'cpuCfsQuota': ?cpuCfsQuota,
      'cpuCfsQuotaPeriod': ?cpuCfsQuotaPeriod,
      'cpuManagerPolicy': ?cpuManagerPolicy,
      'crashLoopBackOff':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolNodeConfigKubeletConfigCrashLoopBackOff,
            Map<String, dynamic>
          >(crashLoopBackOff, (value) => value.toMap()),
      'evictionMaxPodGracePeriodSeconds': ?evictionMaxPodGracePeriodSeconds,
      'evictionMinimumReclaim':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolNodeConfigKubeletConfigEvictionMinimumReclaim,
            Map<String, dynamic>
          >(evictionMinimumReclaim, (value) => value.toMap()),
      'evictionSoft':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolNodeConfigKubeletConfigEvictionSoft,
            Map<String, dynamic>
          >(evictionSoft, (value) => value.toMap()),
      'evictionSoftGracePeriod':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolNodeConfigKubeletConfigEvictionSoftGracePeriod,
            Map<String, dynamic>
          >(evictionSoftGracePeriod, (value) => value.toMap()),
      'imageGcHighThresholdPercent': ?imageGcHighThresholdPercent,
      'imageGcLowThresholdPercent': ?imageGcLowThresholdPercent,
      'imageMaximumGcAge': ?imageMaximumGcAge,
      'imageMinimumGcAge': ?imageMinimumGcAge,
      'insecureKubeletReadonlyPortEnabled': ?insecureKubeletReadonlyPortEnabled,
      'maxParallelImagePulls': ?maxParallelImagePulls,
      'memoryManager':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolNodeConfigKubeletConfigMemoryManager,
            Map<String, dynamic>
          >(memoryManager, (value) => value.toMap()),
      'podPidsLimit': ?podPidsLimit,
      'shutdownGracePeriodCriticalPodsSeconds':
          ?shutdownGracePeriodCriticalPodsSeconds,
      'shutdownGracePeriodSeconds': ?shutdownGracePeriodSeconds,
      'singleProcessOomKill': ?singleProcessOomKill,
      'topologyManager':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolNodeConfigKubeletConfigTopologyManager,
            Map<String, dynamic>
          >(topologyManager, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedUnsafeSysctls: pulumi.decodeOptionalInput(
        map['allowedUnsafeSysctls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      containerLogMaxFiles: pulumi.decodeOptionalInput(
        map['containerLogMaxFiles'],
        pulumi.decodeInt,
      ),
      containerLogMaxSize: pulumi.decodeOptionalInput(
        map['containerLogMaxSize'],
        pulumi.decodeString,
      ),
      cpuCfsQuota: pulumi.decodeOptionalInput(
        map['cpuCfsQuota'],
        pulumi.decodeBool,
      ),
      cpuCfsQuotaPeriod: pulumi.decodeOptionalInput(
        map['cpuCfsQuotaPeriod'],
        pulumi.decodeString,
      ),
      cpuManagerPolicy: pulumi.decodeOptionalInput(
        map['cpuManagerPolicy'],
        pulumi.decodeString,
      ),
      crashLoopBackOff: pulumi.decodeOptionalObjectInput(
        map['crashLoopBackOff'],
        NodePoolNodeConfigKubeletConfigCrashLoopBackOff.fromMap,
      ),
      evictionMaxPodGracePeriodSeconds: pulumi.decodeOptionalInput(
        map['evictionMaxPodGracePeriodSeconds'],
        pulumi.decodeInt,
      ),
      evictionMinimumReclaim: pulumi.decodeOptionalObjectInput(
        map['evictionMinimumReclaim'],
        NodePoolNodeConfigKubeletConfigEvictionMinimumReclaim.fromMap,
      ),
      evictionSoft: pulumi.decodeOptionalObjectInput(
        map['evictionSoft'],
        NodePoolNodeConfigKubeletConfigEvictionSoft.fromMap,
      ),
      evictionSoftGracePeriod: pulumi.decodeOptionalObjectInput(
        map['evictionSoftGracePeriod'],
        NodePoolNodeConfigKubeletConfigEvictionSoftGracePeriod.fromMap,
      ),
      imageGcHighThresholdPercent: pulumi.decodeOptionalInput(
        map['imageGcHighThresholdPercent'],
        pulumi.decodeInt,
      ),
      imageGcLowThresholdPercent: pulumi.decodeOptionalInput(
        map['imageGcLowThresholdPercent'],
        pulumi.decodeInt,
      ),
      imageMaximumGcAge: pulumi.decodeOptionalInput(
        map['imageMaximumGcAge'],
        pulumi.decodeString,
      ),
      imageMinimumGcAge: pulumi.decodeOptionalInput(
        map['imageMinimumGcAge'],
        pulumi.decodeString,
      ),
      insecureKubeletReadonlyPortEnabled: pulumi.decodeOptionalInput(
        map['insecureKubeletReadonlyPortEnabled'],
        pulumi.decodeString,
      ),
      maxParallelImagePulls: pulumi.decodeOptionalInput(
        map['maxParallelImagePulls'],
        pulumi.decodeInt,
      ),
      memoryManager: pulumi.decodeOptionalObjectInput(
        map['memoryManager'],
        NodePoolNodeConfigKubeletConfigMemoryManager.fromMap,
      ),
      podPidsLimit: pulumi.decodeOptionalInput(
        map['podPidsLimit'],
        pulumi.decodeInt,
      ),
      shutdownGracePeriodCriticalPodsSeconds: pulumi.decodeOptionalInput(
        map['shutdownGracePeriodCriticalPodsSeconds'],
        pulumi.decodeInt,
      ),
      shutdownGracePeriodSeconds: pulumi.decodeOptionalInput(
        map['shutdownGracePeriodSeconds'],
        pulumi.decodeInt,
      ),
      singleProcessOomKill: pulumi.decodeOptionalInput(
        map['singleProcessOomKill'],
        pulumi.decodeBool,
      ),
      topologyManager: pulumi.decodeOptionalObjectInput(
        map['topologyManager'],
        NodePoolNodeConfigKubeletConfigTopologyManager.fromMap,
      ),
    );
  }
}
