// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameters to be applied to the cluster-autoscaler when enabled
class const ManagedClusterPropertiesResponseAutoScalerProfile({
  /// Detects similar node pools and balances the number of nodes between them. Valid values are 'true' and 'false'
  final pulumi.Input<String?>? balanceSimilarNodeGroups,

  /// DaemonSet pods will be gracefully terminated from empty nodes. If set to true, all daemonset pods on empty nodes will be evicted before deletion of the node. If the daemonset pod cannot be evicted another node will be chosen for scaling. If set to false, the node will be deleted without ensuring that daemonset pods are deleted or evicted.
  final pulumi.Input<bool?>? daemonsetEvictionForEmptyNodes,

  /// DaemonSet pods will be gracefully terminated from non-empty nodes. If set to true, all daemonset pods on occupied nodes will be evicted before deletion of the node. If the daemonset pod cannot be evicted another node will be chosen for scaling. If set to false, the node will be deleted without ensuring that daemonset pods are deleted or evicted.
  final pulumi.Input<bool?>? daemonsetEvictionForOccupiedNodes,

  /// The expander to use when scaling up. If not specified, the default is 'random'. See [expanders](https://github.com/kubernetes/autoscaler/blob/master/cluster-autoscaler/FAQ.md#what-are-expanders) for more information.
  final pulumi.Input<String?>? expander,

  /// Should CA ignore DaemonSet pods when calculating resource utilization for scaling down. If set to true, the resources used by daemonset will be taken into account when making scaling down decisions.
  final pulumi.Input<bool?>? ignoreDaemonsetsUtilization,

  /// The maximum number of empty nodes that can be deleted at the same time. This must be a positive integer. The default is 10.
  final pulumi.Input<String?>? maxEmptyBulkDelete,

  /// The maximum number of seconds the cluster autoscaler waits for pod termination when trying to scale down a node. The default is 600.
  final pulumi.Input<String?>? maxGracefulTerminationSec,

  /// The maximum time the autoscaler waits for a node to be provisioned. The default is '15m'. Values must be an integer followed by an 'm'. No unit of time other than minutes (m) is supported.
  final pulumi.Input<String?>? maxNodeProvisionTime,

  /// The maximum percentage of unready nodes in the cluster. After this percentage is exceeded, cluster autoscaler halts operations. The default is 45. The maximum is 100 and the minimum is 0.
  final pulumi.Input<String?>? maxTotalUnreadyPercentage,

  /// Ignore unscheduled pods before they're a certain age. For scenarios like burst/batch scale where you don't want CA to act before the kubernetes scheduler could schedule all the pods, you can tell CA to ignore unscheduled pods before they're a certain age. The default is '0s'. Values must be an integer followed by a unit ('s' for seconds, 'm' for minutes, 'h' for hours, etc).
  final pulumi.Input<String?>? newPodScaleUpDelay,

  /// The number of allowed unready nodes, irrespective of max-total-unready-percentage. This must be an integer. The default is 3.
  final pulumi.Input<String?>? okTotalUnreadyCount,

  /// How long after scale up that scale down evaluation resumes. The default is '10m'. Values must be an integer followed by an 'm'. No unit of time other than minutes (m) is supported.
  final pulumi.Input<String?>? scaleDownDelayAfterAdd,

  /// How long after node deletion that scale down evaluation resumes. The default is the scan-interval. Values must be an integer followed by an 'm'. No unit of time other than minutes (m) is supported.
  final pulumi.Input<String?>? scaleDownDelayAfterDelete,

  /// How long after scale down failure that scale down evaluation resumes. The default is '3m'. Values must be an integer followed by an 'm'. No unit of time other than minutes (m) is supported.
  final pulumi.Input<String?>? scaleDownDelayAfterFailure,

  /// How long a node should be unneeded before it is eligible for scale down. The default is '10m'. Values must be an integer followed by an 'm'. No unit of time other than minutes (m) is supported.
  final pulumi.Input<String?>? scaleDownUnneededTime,

  /// How long an unready node should be unneeded before it is eligible for scale down. The default is '20m'. Values must be an integer followed by an 'm'. No unit of time other than minutes (m) is supported.
  final pulumi.Input<String?>? scaleDownUnreadyTime,

  /// Node utilization level, defined as sum of requested resources divided by capacity, below which a node can be considered for scale down. The default is '0.5'.
  final pulumi.Input<String?>? scaleDownUtilizationThreshold,

  /// How often cluster is reevaluated for scale up or down. The default is '10'. Values must be an integer number of seconds.
  final pulumi.Input<String?>? scanInterval,

  /// If cluster autoscaler will skip deleting nodes with pods with local storage, for example, EmptyDir or HostPath. The default is true.
  final pulumi.Input<String?>? skipNodesWithLocalStorage,

  /// If cluster autoscaler will skip deleting nodes with pods from kube-system (except for DaemonSet or mirror pods). The default is true.
  final pulumi.Input<String?>? skipNodesWithSystemPods,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'balanceSimilarNodeGroups': ?balanceSimilarNodeGroups,
      'daemonsetEvictionForEmptyNodes': ?daemonsetEvictionForEmptyNodes,
      'daemonsetEvictionForOccupiedNodes': ?daemonsetEvictionForOccupiedNodes,
      'expander': ?expander,
      'ignoreDaemonsetsUtilization': ?ignoreDaemonsetsUtilization,
      'maxEmptyBulkDelete': ?maxEmptyBulkDelete,
      'maxGracefulTerminationSec': ?maxGracefulTerminationSec,
      'maxNodeProvisionTime': ?maxNodeProvisionTime,
      'maxTotalUnreadyPercentage': ?maxTotalUnreadyPercentage,
      'newPodScaleUpDelay': ?newPodScaleUpDelay,
      'okTotalUnreadyCount': ?okTotalUnreadyCount,
      'scaleDownDelayAfterAdd': ?scaleDownDelayAfterAdd,
      'scaleDownDelayAfterDelete': ?scaleDownDelayAfterDelete,
      'scaleDownDelayAfterFailure': ?scaleDownDelayAfterFailure,
      'scaleDownUnneededTime': ?scaleDownUnneededTime,
      'scaleDownUnreadyTime': ?scaleDownUnreadyTime,
      'scaleDownUtilizationThreshold': ?scaleDownUtilizationThreshold,
      'scanInterval': ?scanInterval,
      'skipNodesWithLocalStorage': ?skipNodesWithLocalStorage,
      'skipNodesWithSystemPods': ?skipNodesWithSystemPods,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      balanceSimilarNodeGroups: pulumi.decodeOptionalInput(
        map['balanceSimilarNodeGroups'],
        pulumi.decodeString,
      ),
      daemonsetEvictionForEmptyNodes: pulumi.decodeOptionalInput(
        map['daemonsetEvictionForEmptyNodes'],
        pulumi.decodeBool,
      ),
      daemonsetEvictionForOccupiedNodes: pulumi.decodeOptionalInput(
        map['daemonsetEvictionForOccupiedNodes'],
        pulumi.decodeBool,
      ),
      expander: pulumi.decodeOptionalInput(
        map['expander'],
        pulumi.decodeString,
      ),
      ignoreDaemonsetsUtilization: pulumi.decodeOptionalInput(
        map['ignoreDaemonsetsUtilization'],
        pulumi.decodeBool,
      ),
      maxEmptyBulkDelete: pulumi.decodeOptionalInput(
        map['maxEmptyBulkDelete'],
        pulumi.decodeString,
      ),
      maxGracefulTerminationSec: pulumi.decodeOptionalInput(
        map['maxGracefulTerminationSec'],
        pulumi.decodeString,
      ),
      maxNodeProvisionTime: pulumi.decodeOptionalInput(
        map['maxNodeProvisionTime'],
        pulumi.decodeString,
      ),
      maxTotalUnreadyPercentage: pulumi.decodeOptionalInput(
        map['maxTotalUnreadyPercentage'],
        pulumi.decodeString,
      ),
      newPodScaleUpDelay: pulumi.decodeOptionalInput(
        map['newPodScaleUpDelay'],
        pulumi.decodeString,
      ),
      okTotalUnreadyCount: pulumi.decodeOptionalInput(
        map['okTotalUnreadyCount'],
        pulumi.decodeString,
      ),
      scaleDownDelayAfterAdd: pulumi.decodeOptionalInput(
        map['scaleDownDelayAfterAdd'],
        pulumi.decodeString,
      ),
      scaleDownDelayAfterDelete: pulumi.decodeOptionalInput(
        map['scaleDownDelayAfterDelete'],
        pulumi.decodeString,
      ),
      scaleDownDelayAfterFailure: pulumi.decodeOptionalInput(
        map['scaleDownDelayAfterFailure'],
        pulumi.decodeString,
      ),
      scaleDownUnneededTime: pulumi.decodeOptionalInput(
        map['scaleDownUnneededTime'],
        pulumi.decodeString,
      ),
      scaleDownUnreadyTime: pulumi.decodeOptionalInput(
        map['scaleDownUnreadyTime'],
        pulumi.decodeString,
      ),
      scaleDownUtilizationThreshold: pulumi.decodeOptionalInput(
        map['scaleDownUtilizationThreshold'],
        pulumi.decodeString,
      ),
      scanInterval: pulumi.decodeOptionalInput(
        map['scanInterval'],
        pulumi.decodeString,
      ),
      skipNodesWithLocalStorage: pulumi.decodeOptionalInput(
        map['skipNodesWithLocalStorage'],
        pulumi.decodeString,
      ),
      skipNodesWithSystemPods: pulumi.decodeOptionalInput(
        map['skipNodesWithSystemPods'],
        pulumi.decodeString,
      ),
    );
  }
}
