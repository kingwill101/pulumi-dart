// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPoolNodePlacement({
  /// The placement policy for allocating nodes in the pool.
  required final pulumi.Input<String> policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policy': policy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(policy: pulumi.decodeInput(map['policy'], pulumi.decodeString));
  }
}
