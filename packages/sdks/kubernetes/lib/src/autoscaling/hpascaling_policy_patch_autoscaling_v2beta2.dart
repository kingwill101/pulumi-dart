// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// HPAScalingPolicy is a single policy which must hold true for a specified past interval.
class const HPAScalingPolicyPatchAutoscalingV2beta2({
  /// PeriodSeconds specifies the window of time for which the policy should hold true. PeriodSeconds must be greater than zero and less than or equal to 1800 (30 min).
  final pulumi.Input<int?>? periodSeconds,

  /// Type is used to specify the scaling policy.
  final pulumi.Input<String?>? type,

  /// Value contains the amount of change which is permitted by the policy. It must be greater than zero
  final pulumi.Input<int?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'periodSeconds': ?periodSeconds,
      'type': ?type,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      periodSeconds: pulumi.decodeOptionalInput(
        map['periodSeconds'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeInt),
    );
  }
}
