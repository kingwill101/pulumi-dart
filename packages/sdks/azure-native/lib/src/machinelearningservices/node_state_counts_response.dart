// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Counts of various compute node states on the amlCompute.
class const NodeStateCountsResponse({
  /// Number of compute nodes in idle state.
  required final pulumi.Input<int> idleNodeCount,

  /// Number of compute nodes which are leaving the amlCompute.
  required final pulumi.Input<int> leavingNodeCount,

  /// Number of compute nodes which are in preempted state.
  required final pulumi.Input<int> preemptedNodeCount,

  /// Number of compute nodes which are being prepared.
  required final pulumi.Input<int> preparingNodeCount,

  /// Number of compute nodes which are running jobs.
  required final pulumi.Input<int> runningNodeCount,

  /// Number of compute nodes which are in unusable state.
  required final pulumi.Input<int> unusableNodeCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idleNodeCount': idleNodeCount,
      'leavingNodeCount': leavingNodeCount,
      'preemptedNodeCount': preemptedNodeCount,
      'preparingNodeCount': preparingNodeCount,
      'runningNodeCount': runningNodeCount,
      'unusableNodeCount': unusableNodeCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idleNodeCount: pulumi.decodeInput(map['idleNodeCount'], pulumi.decodeInt),
      leavingNodeCount: pulumi.decodeInput(
        map['leavingNodeCount'],
        pulumi.decodeInt,
      ),
      preemptedNodeCount: pulumi.decodeInput(
        map['preemptedNodeCount'],
        pulumi.decodeInt,
      ),
      preparingNodeCount: pulumi.decodeInput(
        map['preparingNodeCount'],
        pulumi.decodeInt,
      ),
      runningNodeCount: pulumi.decodeInput(
        map['runningNodeCount'],
        pulumi.decodeInt,
      ),
      unusableNodeCount: pulumi.decodeInput(
        map['unusableNodeCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
