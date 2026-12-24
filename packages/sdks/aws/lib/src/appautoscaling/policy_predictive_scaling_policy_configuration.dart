// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_predictive_scaling_policy_configuration_metric_specification.dart';

class const PolicyPredictiveScalingPolicyConfiguration({
  /// Behavior applied if the forecast capacity approaches or exceeds the maximum capacity. Valid values are `HonorMaxCapacity` and `IncreaseMaxCapacity`.
  final pulumi.Input<String?>? maxCapacityBreachBehavior,

  /// Size of the capacity buffer to use when the forecast capacity is close to or exceeds the maximum capacity. The value is specified as a percentage relative to the forecast capacity. Required if the `maxCapacityBreachBehavior` argument is set to `IncreaseMaxCapacity`, and cannot be used otherwise.
  final pulumi.Input<int?>? maxCapacityBuffer,

  /// Metrics and target utilization to use for predictive scaling. See `predictive_scaling_policy_configuration.metric_specification` Block for details.
  required final pulumi.Input<
    List<PolicyPredictiveScalingPolicyConfigurationMetricSpecification>
  >
  metricSpecifications,

  /// Predictive scaling mode. Valid values are `ForecastOnly` and `ForecastAndScale`.
  final pulumi.Input<String?>? mode,

  /// Amount of time, in seconds, that the start time can be advanced.
  final pulumi.Input<int?>? schedulingBufferTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxCapacityBreachBehavior': ?maxCapacityBreachBehavior,
      'maxCapacityBuffer': ?maxCapacityBuffer,
      'metricSpecifications':
          pulumi.Input.mapInputValue<
            List<PolicyPredictiveScalingPolicyConfigurationMetricSpecification>,
            List<Map<String, dynamic>>
          >(
            metricSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyPredictiveScalingPolicyConfigurationMetricSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
        pulumi.decodeInt,
      ),
      metricSpecifications: pulumi.decodeInput(
        map['metricSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyPredictiveScalingPolicyConfigurationMetricSpecification.fromMap,
        ),
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      schedulingBufferTime: pulumi.decodeOptionalInput(
        map['schedulingBufferTime'],
        pulumi.decodeInt,
      ),
    );
  }
}
