// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KxClusterAutoScalingConfiguration({
  /// Metric your cluster will track in order to scale in and out. For example, CPU_UTILIZATION_PERCENTAGE is the average CPU usage across all nodes in a cluster.
  required final pulumi.Input<String> autoScalingMetric,

  /// Highest number of nodes to scale. Cannot be greater than 5.
  required final pulumi.Input<int> maxNodeCount,

  /// Desired value of chosen `autoScalingMetric`. When metric drops below this value, cluster will scale in. When metric goes above this value, cluster will scale out. Can be set between 0 and 100 percent.
  required final pulumi.Input<double> metricTarget,

  /// Lowest number of nodes to scale. Must be at least 1 and less than the `maxNodeCount`. If nodes in cluster belong to multiple availability zones, then `minNodeCount` must be at least 3.
  required final pulumi.Input<int> minNodeCount,

  /// Duration in seconds that FinSpace will wait after a scale in event before initiating another scaling event.
  required final pulumi.Input<double> scaleInCooldownSeconds,

  /// Duration in seconds that FinSpace will wait after a scale out event before initiating another scaling event.
  required final pulumi.Input<double> scaleOutCooldownSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoScalingMetric': autoScalingMetric,
      'maxNodeCount': maxNodeCount,
      'metricTarget': metricTarget,
      'minNodeCount': minNodeCount,
      'scaleInCooldownSeconds': scaleInCooldownSeconds,
      'scaleOutCooldownSeconds': scaleOutCooldownSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoScalingMetric: pulumi.decodeInput(
        map['autoScalingMetric'],
        pulumi.decodeString,
      ),
      maxNodeCount: pulumi.decodeInput(map['maxNodeCount'], pulumi.decodeInt),
      metricTarget: pulumi.decodeInput(
        map['metricTarget'],
        pulumi.decodeNumber,
      ),
      minNodeCount: pulumi.decodeInput(map['minNodeCount'], pulumi.decodeInt),
      scaleInCooldownSeconds: pulumi.decodeInput(
        map['scaleInCooldownSeconds'],
        pulumi.decodeNumber,
      ),
      scaleOutCooldownSeconds: pulumi.decodeInput(
        map['scaleOutCooldownSeconds'],
        pulumi.decodeNumber,
      ),
    );
  }
}
