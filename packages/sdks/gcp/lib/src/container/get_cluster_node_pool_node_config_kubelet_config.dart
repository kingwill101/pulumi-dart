// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_pool_node_config_kubelet_config_crash_loop_back_off.dart';
import 'get_cluster_node_pool_node_config_kubelet_config_eviction_minimum_reclaim.dart';
import 'get_cluster_node_pool_node_config_kubelet_config_eviction_soft.dart';
import 'get_cluster_node_pool_node_config_kubelet_config_eviction_soft_grace_period.dart';
import 'get_cluster_node_pool_node_config_kubelet_config_memory_manager.dart';
import 'get_cluster_node_pool_node_config_kubelet_config_topology_manager.dart';

class const GetClusterNodePoolNodeConfigKubeletConfig({
  /// Defines a comma-separated allowlist of unsafe sysctls or sysctl patterns which can be set on the Pods.
  required final pulumi.Input<List<String>> allowedUnsafeSysctls,

  /// Defines the maximum number of container log files that can be present for a container.
  required final pulumi.Input<int> containerLogMaxFiles,

  /// Defines the maximum size of the container log file before it is rotated.
  required final pulumi.Input<String> containerLogMaxSize,

  /// Enable CPU CFS quota enforcement for containers that specify CPU limits.
  required final pulumi.Input<bool> cpuCfsQuota,

  /// Set the CPU CFS quota period value 'cpu.cfs_period_us'.
  required final pulumi.Input<String> cpuCfsQuotaPeriod,

  /// Control the CPU management policy on the node.
  required final pulumi.Input<String> cpuManagerPolicy,

  /// Contains configuration options to modify node-level parameters for container restart behavior.
  required final pulumi.Input<
    List<GetClusterNodePoolNodeConfigKubeletConfigCrashLoopBackOff>
  >
  crashLoopBackOffs,

  /// Defines the maximum allowed grace period (in seconds) to use when terminating pods in response to a soft eviction threshold being met.
  required final pulumi.Input<int> evictionMaxPodGracePeriodSeconds,

  /// Defines a map of signal names to percentage that defines minimum reclaims. It describes the minimum amount of a given resource the kubelet will reclaim when performing a pod eviction.
  required final pulumi.Input<
    List<GetClusterNodePoolNodeConfigKubeletConfigEvictionMinimumReclaim>
  >
  evictionMinimumReclaims,

  /// Defines a map of signal names to durations that defines grace periods for soft eviction thresholds. Each soft eviction threshold must have a corresponding grace period.
  required final pulumi.Input<
    List<GetClusterNodePoolNodeConfigKubeletConfigEvictionSoftGracePeriod>
  >
  evictionSoftGracePeriods,

  /// Defines a map of signal names to quantities or percentage that defines soft eviction thresholds.
  required final pulumi.Input<
    List<GetClusterNodePoolNodeConfigKubeletConfigEvictionSoft>
  >
  evictionSofts,

  /// Defines the percent of disk usage after which image garbage collection is always run.
  required final pulumi.Input<int> imageGcHighThresholdPercent,

  /// Defines the percent of disk usage before which image garbage collection is never run. Lowest disk usage to garbage collect to.
  required final pulumi.Input<int> imageGcLowThresholdPercent,

  /// Defines the maximum age an image can be unused before it is garbage collected.
  required final pulumi.Input<String> imageMaximumGcAge,

  /// Defines the minimum age for an unused image before it is garbage collected.
  required final pulumi.Input<String> imageMinimumGcAge,

  /// Controls whether the kubelet read-only port is enabled. It is strongly recommended to set this to `FALSE`. Possible values: `TRUE`, `FALSE`.
  required final pulumi.Input<String> insecureKubeletReadonlyPortEnabled,

  /// Set the maximum number of image pulls in parallel.
  required final pulumi.Input<int> maxParallelImagePulls,

  /// Configuration for the Memory Manager on the node. The memory manager optimizes memory and hugepages allocation for pods, especially those in the Guaranteed QoS class, by influencing NUMA affinity.
  required final pulumi.Input<
    List<GetClusterNodePoolNodeConfigKubeletConfigMemoryManager>
  >
  memoryManagers,

  /// Controls the maximum number of processes allowed to run in a pod.
  required final pulumi.Input<int> podPidsLimit,

  /// Controls the portion of total grace period (in seconds) that is specifically reserved for terminating critical pods.
  required final pulumi.Input<int> shutdownGracePeriodCriticalPodsSeconds,

  /// Controls the total duration of time (in seconds) the node delays shutdown.
  required final pulumi.Input<int> shutdownGracePeriodSeconds,

  /// Defines whether to enable single process OOM killer.
  required final pulumi.Input<bool> singleProcessOomKill,

  /// Configuration for the Topology Manager on the node. The Topology Manager aligns CPU, memory, and device resources on a node to optimize performance, especially for NUMA-aware workloads, by ensuring resource co-location.
  required final pulumi.Input<
    List<GetClusterNodePoolNodeConfigKubeletConfigTopologyManager>
  >
  topologyManagers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedUnsafeSysctls': allowedUnsafeSysctls,
      'containerLogMaxFiles': containerLogMaxFiles,
      'containerLogMaxSize': containerLogMaxSize,
      'cpuCfsQuota': cpuCfsQuota,
      'cpuCfsQuotaPeriod': cpuCfsQuotaPeriod,
      'cpuManagerPolicy': cpuManagerPolicy,
      'crashLoopBackOffs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolNodeConfigKubeletConfigCrashLoopBackOff>,
            List<Map<String, dynamic>>
          >(
            crashLoopBackOffs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigKubeletConfigCrashLoopBackOff,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'evictionMaxPodGracePeriodSeconds': evictionMaxPodGracePeriodSeconds,
      'evictionMinimumReclaims':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolNodeConfigKubeletConfigEvictionMinimumReclaim
            >,
            List<Map<String, dynamic>>
          >(
            evictionMinimumReclaims,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigKubeletConfigEvictionMinimumReclaim,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'evictionSoftGracePeriods':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolNodeConfigKubeletConfigEvictionSoftGracePeriod
            >,
            List<Map<String, dynamic>>
          >(
            evictionSoftGracePeriods,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigKubeletConfigEvictionSoftGracePeriod,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'evictionSofts':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolNodeConfigKubeletConfigEvictionSoft>,
            List<Map<String, dynamic>>
          >(
            evictionSofts,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigKubeletConfigEvictionSoft,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'imageGcHighThresholdPercent': imageGcHighThresholdPercent,
      'imageGcLowThresholdPercent': imageGcLowThresholdPercent,
      'imageMaximumGcAge': imageMaximumGcAge,
      'imageMinimumGcAge': imageMinimumGcAge,
      'insecureKubeletReadonlyPortEnabled': insecureKubeletReadonlyPortEnabled,
      'maxParallelImagePulls': maxParallelImagePulls,
      'memoryManagers':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolNodeConfigKubeletConfigMemoryManager>,
            List<Map<String, dynamic>>
          >(
            memoryManagers,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigKubeletConfigMemoryManager,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'podPidsLimit': podPidsLimit,
      'shutdownGracePeriodCriticalPodsSeconds':
          shutdownGracePeriodCriticalPodsSeconds,
      'shutdownGracePeriodSeconds': shutdownGracePeriodSeconds,
      'singleProcessOomKill': singleProcessOomKill,
      'topologyManagers':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolNodeConfigKubeletConfigTopologyManager>,
            List<Map<String, dynamic>>
          >(
            topologyManagers,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigKubeletConfigTopologyManager,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedUnsafeSysctls: pulumi.decodeInput(
        map['allowedUnsafeSysctls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      containerLogMaxFiles: pulumi.decodeInput(
        map['containerLogMaxFiles'],
        pulumi.decodeInt,
      ),
      containerLogMaxSize: pulumi.decodeInput(
        map['containerLogMaxSize'],
        pulumi.decodeString,
      ),
      cpuCfsQuota: pulumi.decodeInput(map['cpuCfsQuota'], pulumi.decodeBool),
      cpuCfsQuotaPeriod: pulumi.decodeInput(
        map['cpuCfsQuotaPeriod'],
        pulumi.decodeString,
      ),
      cpuManagerPolicy: pulumi.decodeInput(
        map['cpuManagerPolicy'],
        pulumi.decodeString,
      ),
      crashLoopBackOffs: pulumi.decodeInput(
        map['crashLoopBackOffs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigKubeletConfigCrashLoopBackOff.fromMap,
        ),
      ),
      evictionMaxPodGracePeriodSeconds: pulumi.decodeInput(
        map['evictionMaxPodGracePeriodSeconds'],
        pulumi.decodeInt,
      ),
      evictionMinimumReclaims: pulumi.decodeInput(
        map['evictionMinimumReclaims'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigKubeletConfigEvictionMinimumReclaim
              .fromMap,
        ),
      ),
      evictionSoftGracePeriods: pulumi.decodeInput(
        map['evictionSoftGracePeriods'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigKubeletConfigEvictionSoftGracePeriod
              .fromMap,
        ),
      ),
      evictionSofts: pulumi.decodeInput(
        map['evictionSofts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigKubeletConfigEvictionSoft.fromMap,
        ),
      ),
      imageGcHighThresholdPercent: pulumi.decodeInput(
        map['imageGcHighThresholdPercent'],
        pulumi.decodeInt,
      ),
      imageGcLowThresholdPercent: pulumi.decodeInput(
        map['imageGcLowThresholdPercent'],
        pulumi.decodeInt,
      ),
      imageMaximumGcAge: pulumi.decodeInput(
        map['imageMaximumGcAge'],
        pulumi.decodeString,
      ),
      imageMinimumGcAge: pulumi.decodeInput(
        map['imageMinimumGcAge'],
        pulumi.decodeString,
      ),
      insecureKubeletReadonlyPortEnabled: pulumi.decodeInput(
        map['insecureKubeletReadonlyPortEnabled'],
        pulumi.decodeString,
      ),
      maxParallelImagePulls: pulumi.decodeInput(
        map['maxParallelImagePulls'],
        pulumi.decodeInt,
      ),
      memoryManagers: pulumi.decodeInput(
        map['memoryManagers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigKubeletConfigMemoryManager.fromMap,
        ),
      ),
      podPidsLimit: pulumi.decodeInput(map['podPidsLimit'], pulumi.decodeInt),
      shutdownGracePeriodCriticalPodsSeconds: pulumi.decodeInput(
        map['shutdownGracePeriodCriticalPodsSeconds'],
        pulumi.decodeInt,
      ),
      shutdownGracePeriodSeconds: pulumi.decodeInput(
        map['shutdownGracePeriodSeconds'],
        pulumi.decodeInt,
      ),
      singleProcessOomKill: pulumi.decodeInput(
        map['singleProcessOomKill'],
        pulumi.decodeBool,
      ),
      topologyManagers: pulumi.decodeInput(
        map['topologyManagers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigKubeletConfigTopologyManager.fromMap,
        ),
      ),
    );
  }
}
