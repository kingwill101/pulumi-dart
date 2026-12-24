// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodePoolNodeConfigKubeletConfigMemoryManager({
  /// The Memory Manager policy to use. This policy guides how memory and hugepages are allocated and managed for pods on the node, influencing NUMA affinity.
  required final pulumi.Input<String> policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policy': policy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(policy: pulumi.decodeInput(map['policy'], pulumi.decodeString));
  }
}
