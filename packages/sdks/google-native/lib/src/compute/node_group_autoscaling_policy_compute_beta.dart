// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_group_autoscaling_policy_mode_compute_beta.dart';

class const NodeGroupAutoscalingPolicyComputeBeta({
  /// The maximum number of nodes that the group should have. Must be set if autoscaling is enabled. Maximum value allowed is 100.
  final pulumi.Input<int?>? maxNodes,

  /// The minimum number of nodes that the group should have.
  final pulumi.Input<int?>? minNodes,

  /// The autoscaling mode. Set to one of: ON, OFF, or ONLY_SCALE_OUT. For more information, see Autoscaler modes.
  final pulumi.Input<NodeGroupAutoscalingPolicyModeComputeBeta?>? mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxNodes': ?maxNodes,
      'minNodes': ?minNodes,
      'mode':
          ?pulumi.Input.mapOptionalInputValue<
            NodeGroupAutoscalingPolicyModeComputeBeta,
            String
          >(mode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxNodes: pulumi.decodeOptionalInput(map['maxNodes'], pulumi.decodeInt),
      minNodes: pulumi.decodeOptionalInput(map['minNodes'], pulumi.decodeInt),
      mode: pulumi.decodeEnumOptionalInput(
        map['mode'],
        NodeGroupAutoscalingPolicyModeComputeBeta.fromValue,
      ),
    );
  }
}
