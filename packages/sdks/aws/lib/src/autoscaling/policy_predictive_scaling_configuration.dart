// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_predictive_scaling_configuration_metric_specification.dart';

class const PolicyPredictiveScalingConfiguration({
  /// Defines the behavior that should be applied if the forecast capacity approaches or exceeds the maximum capacity of the Auto Scaling group. Valid values are `HonorMaxCapacity` or `IncreaseMaxCapacity`. Default is `HonorMaxCapacity`.
  final pulumi.Input<String?>? maxCapacityBreachBehavior,

  /// Size of the capacity buffer to use when the forecast capacity is close to or exceeds the maximum capacity. Valid range is `0` to `100`. If set to `0`, Amazon EC2 Auto Scaling may scale capacity higher than the maximum capacity to equal but not exceed forecast capacity.
  final pulumi.Input<String?>? maxCapacityBuffer,

  /// This structure includes the metrics and target utilization to use for predictive scaling.
  required final pulumi.Input<
    PolicyPredictiveScalingConfigurationMetricSpecification
  >
  metricSpecification,

  /// Predictive scaling mode. Valid values are `ForecastAndScale` and `ForecastOnly`. Default is `ForecastOnly`.
  final pulumi.Input<String?>? mode,

  /// Amount of time, in seconds, by which the instance launch time can be advanced. Minimum is `0`.
  final pulumi.Input<String?>? schedulingBufferTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxCapacityBreachBehavior': ?maxCapacityBreachBehavior,
      'maxCapacityBuffer': ?maxCapacityBuffer,
      'metricSpecification':
          pulumi.Input.mapInputValue<
            PolicyPredictiveScalingConfigurationMetricSpecification,
            Map<String, dynamic>
          >(metricSpecification, (value) => value.toMap()),
      'mode': ?mode,
      'schedulingBufferTime': ?schedulingBufferTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxCapacityBreachBehavior: pulumi.decodeOptionalInput(
        map['maxCapacityBreachBehavior'],
        pulumi.decodeString,
      ),
      maxCapacityBuffer: pulumi.decodeOptionalInput(
        map['maxCapacityBuffer'],
        pulumi.decodeString,
      ),
      metricSpecification: pulumi.decodeObjectInput(
        map['metricSpecification'],
        PolicyPredictiveScalingConfigurationMetricSpecification.fromMap,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      schedulingBufferTime: pulumi.decodeOptionalInput(
        map['schedulingBufferTime'],
        pulumi.decodeString,
      ),
    );
  }
}
