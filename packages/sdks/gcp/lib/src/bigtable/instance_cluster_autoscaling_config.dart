// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceClusterAutoscalingConfig({
  /// The target CPU utilization for autoscaling, in percentage. Must be between 10 and 80.
  required final pulumi.Input<int> cpuTarget,

  /// The maximum number of nodes for autoscaling.
  required final pulumi.Input<int> maxNodes,

  /// The minimum number of nodes for autoscaling.
  required final pulumi.Input<int> minNodes,

  /// The target storage utilization for autoscaling, in GB, for each node in a cluster. This number is limited between 2560 (2.5TiB) and 5120 (5TiB) for a SSD cluster and between 8192 (8TiB) and 16384 (16 TiB) for an HDD cluster. If not set, whatever is already set for the cluster will not change, or if the cluster is just being created, it will use the default value of 2560 for SSD clusters and 8192 for HDD clusters.
  final pulumi.Input<int?>? storageTarget,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuTarget': cpuTarget,
      'maxNodes': maxNodes,
      'minNodes': minNodes,
      'storageTarget': ?storageTarget,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuTarget: pulumi.decodeInput(map['cpuTarget'], pulumi.decodeInt),
      maxNodes: pulumi.decodeInput(map['maxNodes'], pulumi.decodeInt),
      minNodes: pulumi.decodeInput(map['minNodes'], pulumi.decodeInt),
      storageTarget: pulumi.decodeOptionalInput(
        map['storageTarget'],
        pulumi.decodeInt,
      ),
    );
  }
}
