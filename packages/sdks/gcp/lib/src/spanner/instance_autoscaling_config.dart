// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_autoscaling_config_asymmetric_autoscaling_option.dart';
import 'instance_autoscaling_config_autoscaling_limits.dart';
import 'instance_autoscaling_config_autoscaling_targets.dart';

class const InstanceAutoscalingConfig({
  /// Asymmetric autoscaling options for specific replicas.
  /// Structure is documented below.
  final pulumi.Input<
    List<InstanceAutoscalingConfigAsymmetricAutoscalingOption>?
  >?
  asymmetricAutoscalingOptions,

  /// Defines scale in controls to reduce the risk of response latency
  /// and outages due to abrupt scale-in events. Users can define the minimum and
  /// maximum compute capacity allocated to the instance, and the autoscaler will
  /// only scale within that range. Users can either use nodes or processing
  /// units to specify the limits, but should use the same unit to set both the
  /// minLimit and max_limit.
  /// Structure is documented below.
  final pulumi.Input<InstanceAutoscalingConfigAutoscalingLimits?>?
  autoscalingLimits,

  /// Defines scale in controls to reduce the risk of response latency
  /// and outages due to abrupt scale-in events
  /// Structure is documented below.
  final pulumi.Input<InstanceAutoscalingConfigAutoscalingTargets?>?
  autoscalingTargets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asymmetricAutoscalingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceAutoscalingConfigAsymmetricAutoscalingOption>,
            List<Map<String, dynamic>>
          >(
            asymmetricAutoscalingOptions,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceAutoscalingConfigAsymmetricAutoscalingOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'autoscalingLimits':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceAutoscalingConfigAutoscalingLimits,
            Map<String, dynamic>
          >(autoscalingLimits, (value) => value.toMap()),
      'autoscalingTargets':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceAutoscalingConfigAutoscalingTargets,
            Map<String, dynamic>
          >(autoscalingTargets, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asymmetricAutoscalingOptions: pulumi.decodeOptionalInput(
        map['asymmetricAutoscalingOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceAutoscalingConfigAsymmetricAutoscalingOption.fromMap,
        ),
      ),
      autoscalingLimits: pulumi.decodeOptionalObjectInput(
        map['autoscalingLimits'],
        InstanceAutoscalingConfigAutoscalingLimits.fromMap,
      ),
      autoscalingTargets: pulumi.decodeOptionalObjectInput(
        map['autoscalingTargets'],
        InstanceAutoscalingConfigAutoscalingTargets.fromMap,
      ),
    );
  }
}
