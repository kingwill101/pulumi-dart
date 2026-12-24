// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NodeGroupAutoscalingPolicyResponseComputeBeta({
  /// The maximum number of nodes that the group should have. Must be set if autoscaling is enabled. Maximum value allowed is 100.
  required final pulumi.Input<int> maxNodes,

  /// The minimum number of nodes that the group should have.
  required final pulumi.Input<int> minNodes,

  /// The autoscaling mode. Set to one of: ON, OFF, or ONLY_SCALE_OUT. For more information, see Autoscaler modes.
  required final pulumi.Input<String> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxNodes': maxNodes,
      'minNodes': minNodes,
      'mode': mode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxNodes: pulumi.decodeInput(map['maxNodes'], pulumi.decodeInt),
      minNodes: pulumi.decodeInput(map['minNodes'], pulumi.decodeInt),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
    );
  }
}
