// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_autoscaler_autoscaling_policy_scale_down_control_max_scaled_down_replicas.dart';

class const RegionAutoscalerAutoscalingPolicyScaleDownControl({
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    RegionAutoscalerAutoscalingPolicyScaleDownControlMaxScaledDownReplicas?
  >?
  maxScaledDownReplicas,

  /// How long back autoscaling should look when computing recommendations
  /// to include directives regarding slower scale down, as described above.
  final pulumi.Input<int?>? timeWindowSec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxScaledDownReplicas':
          ?pulumi.Input.mapOptionalInputValue<
            RegionAutoscalerAutoscalingPolicyScaleDownControlMaxScaledDownReplicas,
            Map<String, dynamic>
          >(maxScaledDownReplicas, (value) => value.toMap()),
      'timeWindowSec': ?timeWindowSec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxScaledDownReplicas: pulumi.decodeOptionalObjectInput(
        map['maxScaledDownReplicas'],
        RegionAutoscalerAutoscalingPolicyScaleDownControlMaxScaledDownReplicas
            .fromMap,
      ),
      timeWindowSec: pulumi.decodeOptionalInput(
        map['timeWindowSec'],
        pulumi.decodeInt,
      ),
    );
  }
}
