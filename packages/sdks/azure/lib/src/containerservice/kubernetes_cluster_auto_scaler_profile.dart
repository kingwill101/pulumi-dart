// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterAutoScalerProfile({
  /// Detect similar node groups and balance the number of nodes between them. Defaults to `false`.
  final pulumi.Input<bool?>? balanceSimilarNodeGroups,

  /// Whether DaemonSet pods will be gracefully terminated from empty nodes. Defaults to `false`.
  final pulumi.Input<bool?>? daemonsetEvictionForEmptyNodesEnabled,

  /// Whether DaemonSet pods will be gracefully terminated from non-empty nodes. Defaults to `true`.
  final pulumi.Input<bool?>? daemonsetEvictionForOccupiedNodesEnabled,

  /// Maximum number of empty nodes that can be deleted at the same time. Defaults to `10`.
  final pulumi.Input<String?>? emptyBulkDeleteMax,

  /// Expander to use. Possible values are `least-waste`, `priority`, `most-pods` and `random`. Defaults to `random`.
  final pulumi.Input<String?>? expander,

  /// Whether DaemonSet pods will be ignored when calculating resource utilization for scale down. Defaults to `false`.
  final pulumi.Input<bool?>? ignoreDaemonsetsUtilizationEnabled,

  /// Maximum number of seconds the cluster autoscaler waits for pod termination when trying to scale down a node. Defaults to `600`.
  final pulumi.Input<String?>? maxGracefulTerminationSec,

  /// Maximum time the autoscaler waits for a node to be provisioned. Defaults to `15m`.
  final pulumi.Input<String?>? maxNodeProvisioningTime,

  /// Maximum Number of allowed unready nodes. Defaults to `3`.
  final pulumi.Input<int?>? maxUnreadyNodes,

  /// Maximum percentage of unready nodes the cluster autoscaler will stop if the percentage is exceeded. Defaults to `45`.
  final pulumi.Input<double?>? maxUnreadyPercentage,

  /// For scenarios like burst/batch scale where you don't want CA to act before the kubernetes scheduler could schedule all the pods, you can tell CA to ignore unscheduled pods before they're a certain age. Defaults to `10s`.
  final pulumi.Input<String?>? newPodScaleUpDelay,

  /// How long after the scale up of AKS nodes the scale down evaluation resumes. Defaults to `10m`.
  final pulumi.Input<String?>? scaleDownDelayAfterAdd,

  /// How long after node deletion that scale down evaluation resumes. Defaults to the value used for `scanInterval`.
  final pulumi.Input<String?>? scaleDownDelayAfterDelete,

  /// How long after scale down failure that scale down evaluation resumes. Defaults to `3m`.
  final pulumi.Input<String?>? scaleDownDelayAfterFailure,

  /// How long a node should be unneeded before it is eligible for scale down. Defaults to `10m`.
  final pulumi.Input<String?>? scaleDownUnneeded,

  /// How long an unready node should be unneeded before it is eligible for scale down. Defaults to `20m`.
  final pulumi.Input<String?>? scaleDownUnready,

  /// Node utilization level, defined as sum of requested resources divided by capacity, below which a node can be considered for scale down. Defaults to `0.5`.
  final pulumi.Input<String?>? scaleDownUtilizationThreshold,

  /// How often the AKS Cluster should be re-evaluated for scale up/down. Defaults to `10s`.
  final pulumi.Input<String?>? scanInterval,

  /// If `true` cluster autoscaler will never delete nodes with pods with local storage, for example, EmptyDir or HostPath. Defaults to `false`.
  /// &lt;!-- Note: Although Azure’s API default is `true`, Terraform sends the zero-value (`false`) whenever an `autoScalerProfile` block is present but this field isn’t set. --&gt;
  final pulumi.Input<bool?>? skipNodesWithLocalStorage,

  /// If `true` cluster autoscaler will never delete nodes with pods from kube-system (except for DaemonSet or mirror pods). Defaults to `true`.
  final pulumi.Input<bool?>? skipNodesWithSystemPods,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'balanceSimilarNodeGroups': ?balanceSimilarNodeGroups,
      'daemonsetEvictionForEmptyNodesEnabled':
          ?daemonsetEvictionForEmptyNodesEnabled,
      'daemonsetEvictionForOccupiedNodesEnabled':
          ?daemonsetEvictionForOccupiedNodesEnabled,
      'emptyBulkDeleteMax': ?emptyBulkDeleteMax,
      'expander': ?expander,
      'ignoreDaemonsetsUtilizationEnabled': ?ignoreDaemonsetsUtilizationEnabled,
      'maxGracefulTerminationSec': ?maxGracefulTerminationSec,
      'maxNodeProvisioningTime': ?maxNodeProvisioningTime,
      'maxUnreadyNodes': ?maxUnreadyNodes,
      'maxUnreadyPercentage': ?maxUnreadyPercentage,
      'newPodScaleUpDelay': ?newPodScaleUpDelay,
      'scaleDownDelayAfterAdd': ?scaleDownDelayAfterAdd,
      'scaleDownDelayAfterDelete': ?scaleDownDelayAfterDelete,
      'scaleDownDelayAfterFailure': ?scaleDownDelayAfterFailure,
      'scaleDownUnneeded': ?scaleDownUnneeded,
      'scaleDownUnready': ?scaleDownUnready,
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
        pulumi.decodeBool,
      ),
      daemonsetEvictionForEmptyNodesEnabled: pulumi.decodeOptionalInput(
        map['daemonsetEvictionForEmptyNodesEnabled'],
        pulumi.decodeBool,
      ),
      daemonsetEvictionForOccupiedNodesEnabled: pulumi.decodeOptionalInput(
        map['daemonsetEvictionForOccupiedNodesEnabled'],
        pulumi.decodeBool,
      ),
      emptyBulkDeleteMax: pulumi.decodeOptionalInput(
        map['emptyBulkDeleteMax'],
        pulumi.decodeString,
      ),
      expander: pulumi.decodeOptionalInput(
        map['expander'],
        pulumi.decodeString,
      ),
      ignoreDaemonsetsUtilizationEnabled: pulumi.decodeOptionalInput(
        map['ignoreDaemonsetsUtilizationEnabled'],
        pulumi.decodeBool,
      ),
      maxGracefulTerminationSec: pulumi.decodeOptionalInput(
        map['maxGracefulTerminationSec'],
        pulumi.decodeString,
      ),
      maxNodeProvisioningTime: pulumi.decodeOptionalInput(
        map['maxNodeProvisioningTime'],
        pulumi.decodeString,
      ),
      maxUnreadyNodes: pulumi.decodeOptionalInput(
        map['maxUnreadyNodes'],
        pulumi.decodeInt,
      ),
      maxUnreadyPercentage: pulumi.decodeOptionalInput(
        map['maxUnreadyPercentage'],
        pulumi.decodeNumber,
      ),
      newPodScaleUpDelay: pulumi.decodeOptionalInput(
        map['newPodScaleUpDelay'],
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
      scaleDownUnneeded: pulumi.decodeOptionalInput(
        map['scaleDownUnneeded'],
        pulumi.decodeString,
      ),
      scaleDownUnready: pulumi.decodeOptionalInput(
        map['scaleDownUnready'],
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
        pulumi.decodeBool,
      ),
      skipNodesWithSystemPods: pulumi.decodeOptionalInput(
        map['skipNodesWithSystemPods'],
        pulumi.decodeBool,
      ),
    );
  }
}
