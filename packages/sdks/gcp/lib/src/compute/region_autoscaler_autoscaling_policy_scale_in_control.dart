// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_autoscaler_autoscaling_policy_scale_in_control_max_scaled_in_replicas.dart';

class const RegionAutoscalerAutoscalingPolicyScaleInControl({
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    RegionAutoscalerAutoscalingPolicyScaleInControlMaxScaledInReplicas?
  >?
  maxScaledInReplicas,

  /// How long back autoscaling should look when computing recommendations
  /// to include directives regarding slower scale down, as described above.
  final pulumi.Input<int?>? timeWindowSec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxScaledInReplicas':
          ?pulumi.Input.mapOptionalInputValue<
            RegionAutoscalerAutoscalingPolicyScaleInControlMaxScaledInReplicas,
            Map<String, dynamic>
          >(maxScaledInReplicas, (value) => value.toMap()),
      'timeWindowSec': ?timeWindowSec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxScaledInReplicas: pulumi.decodeOptionalObjectInput(
        map['maxScaledInReplicas'],
        RegionAutoscalerAutoscalingPolicyScaleInControlMaxScaledInReplicas
            .fromMap,
      ),
      timeWindowSec: pulumi.decodeOptionalInput(
        map['timeWindowSec'],
        pulumi.decodeInt,
      ),
    );
  }
}
