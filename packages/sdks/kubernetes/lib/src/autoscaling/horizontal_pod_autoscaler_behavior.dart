// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hpascaling_rules.dart';

/// HorizontalPodAutoscalerBehavior configures the scaling behavior of the target in both Up and Down directions (scaleUp and scaleDown fields respectively).
class const HorizontalPodAutoscalerBehavior({
  /// scaleDown is scaling policy for scaling Down. If not set, the default value is to allow to scale down to minReplicas pods, with a 300 second stabilization window (i.e., the highest recommendation for the last 300sec is used).
  final pulumi.Input<HPAScalingRules?>? scaleDown,

  /// scaleUp is scaling policy for scaling Up. If not set, the default value is the higher of:
  /// * increase no more than 4 pods per 60 seconds
  /// * double the number of pods per 60 seconds
  /// No stabilization is used.
  final pulumi.Input<HPAScalingRules?>? scaleUp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scaleDown':
          ?pulumi.Input.mapOptionalInputValue<
            HPAScalingRules,
            Map<String, dynamic>
          >(scaleDown, (value) => value.toMap()),
      'scaleUp':
          ?pulumi.Input.mapOptionalInputValue<
            HPAScalingRules,
            Map<String, dynamic>
          >(scaleUp, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scaleDown: pulumi.decodeOptionalObjectInput(
        map['scaleDown'],
        HPAScalingRules.fromMap,
      ),
      scaleUp: pulumi.decodeOptionalObjectInput(
        map['scaleUp'],
        HPAScalingRules.fromMap,
      ),
    );
  }
}
