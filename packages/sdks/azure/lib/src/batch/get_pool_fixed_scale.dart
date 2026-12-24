// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPoolFixedScale({
  /// The timeout for resize operations.
  required final pulumi.Input<String> resizeTimeout,

  /// The number of nodes in the Batch pool.
  required final pulumi.Input<int> targetDedicatedNodes,

  /// The number of low priority nodes in the Batch pool.
  required final pulumi.Input<int> targetLowPriorityNodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resizeTimeout': resizeTimeout,
      'targetDedicatedNodes': targetDedicatedNodes,
      'targetLowPriorityNodes': targetLowPriorityNodes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resizeTimeout: pulumi.decodeInput(
        map['resizeTimeout'],
        pulumi.decodeString,
      ),
      targetDedicatedNodes: pulumi.decodeInput(
        map['targetDedicatedNodes'],
        pulumi.decodeInt,
      ),
      targetLowPriorityNodes: pulumi.decodeInput(
        map['targetLowPriorityNodes'],
        pulumi.decodeInt,
      ),
    );
  }
}
