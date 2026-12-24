// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PoolFixedScale({
  /// It determines what to do with a node and its running task(s) if the pool size is decreasing. Values are `Requeue`, `RetainedData`, `TaskCompletion` and `Terminate`.
  final pulumi.Input<String?>? nodeDeallocationMethod,

  /// The timeout for resize operations. Defaults to `PT15M`.
  final pulumi.Input<String?>? resizeTimeout,

  /// The number of nodes in the Batch pool. Defaults to `1`.
  final pulumi.Input<int?>? targetDedicatedNodes,

  /// The number of low priority nodes in the Batch pool. Defaults to `0`.
  final pulumi.Input<int?>? targetLowPriorityNodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeDeallocationMethod': ?nodeDeallocationMethod,
      'resizeTimeout': ?resizeTimeout,
      'targetDedicatedNodes': ?targetDedicatedNodes,
      'targetLowPriorityNodes': ?targetLowPriorityNodes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeDeallocationMethod: pulumi.decodeOptionalInput(
        map['nodeDeallocationMethod'],
        pulumi.decodeString,
      ),
      resizeTimeout: pulumi.decodeOptionalInput(
        map['resizeTimeout'],
        pulumi.decodeString,
      ),
      targetDedicatedNodes: pulumi.decodeOptionalInput(
        map['targetDedicatedNodes'],
        pulumi.decodeInt,
      ),
      targetLowPriorityNodes: pulumi.decodeOptionalInput(
        map['targetLowPriorityNodes'],
        pulumi.decodeInt,
      ),
    );
  }
}
