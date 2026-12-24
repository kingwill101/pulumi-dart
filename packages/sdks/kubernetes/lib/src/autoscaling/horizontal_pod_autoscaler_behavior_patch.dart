// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hpascaling_rules_patch.dart';

/// HorizontalPodAutoscalerBehavior configures the scaling behavior of the target in both Up and Down directions (scaleUp and scaleDown fields respectively).
class const HorizontalPodAutoscalerBehaviorPatch({
  /// scaleDown is scaling policy for scaling Down. If not set, the default value is to allow to scale down to minReplicas pods, with a 300 second stabilization window (i.e., the highest recommendation for the last 300sec is used).
  final pulumi.Input<HPAScalingRulesPatch?>? scaleDown,

  /// scaleUp is scaling policy for scaling Up. If not set, the default value is the higher of:
  /// * increase no more than 4 pods per 60 seconds
  /// * double the number of pods per 60 seconds
  /// No stabilization is used.
  final pulumi.Input<HPAScalingRulesPatch?>? scaleUp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scaleDown':
          ?pulumi.Input.mapOptionalInputValue<
            HPAScalingRulesPatch,
            Map<String, dynamic>
          >(scaleDown, (value) => value.toMap()),
      'scaleUp':
          ?pulumi.Input.mapOptionalInputValue<
            HPAScalingRulesPatch,
            Map<String, dynamic>
          >(scaleUp, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scaleDown: pulumi.decodeOptionalObjectInput(
        map['scaleDown'],
        HPAScalingRulesPatch.fromMap,
      ),
      scaleUp: pulumi.decodeOptionalObjectInput(
        map['scaleUp'],
        HPAScalingRulesPatch.fromMap,
      ),
    );
  }
}
