// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterClusterAutoscalerConfiguration({
  /// A list of cluster autoscaler expander strategies to apply in order when selecting which node pool to scale up. Valid values are `random`, `priority`, and `least-waste`. The autoscaler uses each expander from the list to narrow the selection until a single node pool remains. If multiple node pools remain after all expanders are applied, one is chosen at random. When using the `priority` expander, configure priorities in the `cluster-autoscaler-priority-expander` ConfigMap in the `kube-system` namespace (see [Configuring Priority Expander](https://docs.digitalocean.com/products/kubernetes/how-to/autoscale/#configuring-priority-expander)).
  final pulumi.Input<List<String>?>? expanders,

  /// String setting how long a node should be unneeded before it's eligible for scale down.
  final pulumi.Input<String?>? scaleDownUnneededTime,

  /// Float setting the Node utilization level, defined as sum of requested resources divided by capacity, in which a node can be considered for scale down.
  final pulumi.Input<double?>? scaleDownUtilizationThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expanders': ?expanders,
      'scaleDownUnneededTime': ?scaleDownUnneededTime,
      'scaleDownUtilizationThreshold': ?scaleDownUtilizationThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expanders: pulumi.decodeOptionalInput(
        map['expanders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scaleDownUnneededTime: pulumi.decodeOptionalInput(
        map['scaleDownUnneededTime'],
        pulumi.decodeString,
      ),
      scaleDownUtilizationThreshold: pulumi.decodeOptionalInput(
        map['scaleDownUtilizationThreshold'],
        pulumi.decodeNumber,
      ),
    );
  }
}
