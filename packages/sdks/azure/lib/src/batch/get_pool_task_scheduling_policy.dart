// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPoolTaskSchedulingPolicy({
  /// Supported values are `Pack` and `Spread`. `Pack` means as many tasks as possible (taskSlotsPerNode) should be assigned to each node in the pool before any tasks are assigned to the next node in the pool. `Spread` means that tasks should be assigned evenly across all nodes in the pool.
  required final pulumi.Input<String> nodeFillType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nodeFillType': nodeFillType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeFillType: pulumi.decodeInput(
        map['nodeFillType'],
        pulumi.decodeString,
      ),
    );
  }
}
