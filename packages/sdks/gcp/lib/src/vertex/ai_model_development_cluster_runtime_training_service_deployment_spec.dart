// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiModelDevelopmentClusterRuntimeTrainingServiceDeploymentSpec({
  /// (Output)
  /// Number of worker nodes to allocate.
  final pulumi.Input<int?>? workerNodeCount,

  /// (Output)
  /// ID of a node pool on the parent ModelDevelopmentCluster (see
  /// `ModelDevelopmentCluster.node_pools[].id`) on which to place the worker
  /// nodes.
  final pulumi.Input<String?>? workerNodePoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'workerNodeCount': ?workerNodeCount,
      'workerNodePoolId': ?workerNodePoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      workerNodeCount: pulumi.decodeOptionalInput(
        map['workerNodeCount'],
        pulumi.decodeInt,
      ),
      workerNodePoolId: pulumi.decodeOptionalInput(
        map['workerNodePoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
