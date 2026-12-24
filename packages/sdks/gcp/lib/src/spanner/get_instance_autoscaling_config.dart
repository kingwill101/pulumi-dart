// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_autoscaling_config_asymmetric_autoscaling_option.dart';
import 'get_instance_autoscaling_config_autoscaling_limit.dart';
import 'get_instance_autoscaling_config_autoscaling_target.dart';

class const GetInstanceAutoscalingConfig({
  /// Asymmetric autoscaling options for specific replicas.
  required final pulumi.Input<
    List<GetInstanceAutoscalingConfigAsymmetricAutoscalingOption>
  >
  asymmetricAutoscalingOptions,

  /// Defines scale in controls to reduce the risk of response latency
  /// and outages due to abrupt scale-in events. Users can define the minimum and
  /// maximum compute capacity allocated to the instance, and the autoscaler will
  /// only scale within that range. Users can either use nodes or processing
  /// units to specify the limits, but should use the same unit to set both the
  /// minLimit and max_limit.
  required final pulumi.Input<
    List<GetInstanceAutoscalingConfigAutoscalingLimit>
  >
  autoscalingLimits,

  /// Defines scale in controls to reduce the risk of response latency
  /// and outages due to abrupt scale-in events
  required final pulumi.Input<
    List<GetInstanceAutoscalingConfigAutoscalingTarget>
  >
  autoscalingTargets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asymmetricAutoscalingOptions':
          pulumi.Input.mapInputValue<
            List<GetInstanceAutoscalingConfigAsymmetricAutoscalingOption>,
            List<Map<String, dynamic>>
          >(
            asymmetricAutoscalingOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceAutoscalingConfigAsymmetricAutoscalingOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'autoscalingLimits':
          pulumi.Input.mapInputValue<
            List<GetInstanceAutoscalingConfigAutoscalingLimit>,
            List<Map<String, dynamic>>
          >(
            autoscalingLimits,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceAutoscalingConfigAutoscalingLimit,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'autoscalingTargets':
          pulumi.Input.mapInputValue<
            List<GetInstanceAutoscalingConfigAutoscalingTarget>,
            List<Map<String, dynamic>>
          >(
            autoscalingTargets,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceAutoscalingConfigAutoscalingTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asymmetricAutoscalingOptions: pulumi.decodeInput(
        map['asymmetricAutoscalingOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceAutoscalingConfigAsymmetricAutoscalingOption.fromMap,
        ),
      ),
      autoscalingLimits: pulumi.decodeInput(
        map['autoscalingLimits'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceAutoscalingConfigAutoscalingLimit.fromMap,
        ),
      ),
      autoscalingTargets: pulumi.decodeInput(
        map['autoscalingTargets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceAutoscalingConfigAutoscalingTarget.fromMap,
        ),
      ),
    );
  }
}
