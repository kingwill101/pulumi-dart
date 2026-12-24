// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// BareMetalParallelUpgradeConfig defines the parallel upgrade settings for worker node pools.
class const BareMetalParallelUpgradeConfigResponse({
  /// The maximum number of nodes that can be upgraded at once.
  required final pulumi.Input<int> concurrentNodes,

  /// The minimum number of nodes that should be healthy and available during an upgrade. If set to the default value of 0, it is possible that none of the nodes will be available during an upgrade.
  required final pulumi.Input<int> minimumAvailableNodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'concurrentNodes': concurrentNodes,
      'minimumAvailableNodes': minimumAvailableNodes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      concurrentNodes: pulumi.decodeInput(
        map['concurrentNodes'],
        pulumi.decodeInt,
      ),
      minimumAvailableNodes: pulumi.decodeInput(
        map['minimumAvailableNodes'],
        pulumi.decodeInt,
      ),
    );
  }
}
