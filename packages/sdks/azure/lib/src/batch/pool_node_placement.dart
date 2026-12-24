// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PoolNodePlacement({
  /// The placement policy for allocating nodes in the pool. Values are: "Regional": All nodes in the pool will be allocated in the same region; "Zonal": Nodes in the pool will be spread across different zones with the best effort balancing. Defaults to `Regional`.
  final pulumi.Input<String?>? policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policy': ?policy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
    );
  }
}
