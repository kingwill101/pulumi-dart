// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NodePoolPlacementPolicy({
  /// If set, refers to the name of a custom resource policy supplied by the user.
  /// The resource policy must be in the same project and region as the node pool.
  /// If not found, InvalidArgument error is returned.
  final pulumi.Input<String?>? policyName,

  /// The [TPU topology](https://cloud.google.com/kubernetes-engine/docs/concepts/plan-tpus#topology) like `"2x4"` or `"2x2x2"`.
  final pulumi.Input<String?>? tpuTopology,

  /// The type of the policy. Supports a single value: COMPACT.
  /// Specifying COMPACT placement policy type places node pool's nodes in a closer
  /// physical proximity in order to reduce network latency between nodes.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyName': ?policyName,
      'tpuTopology': ?tpuTopology,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyName: pulumi.decodeOptionalInput(
        map['policyName'],
        pulumi.decodeString,
      ),
      tpuTopology: pulumi.decodeOptionalInput(
        map['tpuTopology'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
