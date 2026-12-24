// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scaling_plan_scaling_instruction_customized_load_metric_specification.dart';
import 'scaling_plan_scaling_instruction_predefined_load_metric_specification.dart';
import 'scaling_plan_scaling_instruction_target_tracking_configuration.dart';

class const ScalingPlanScalingInstruction({
  /// Customized load metric to use for predictive scaling. You must specify either `customizedLoadMetricSpecification` or `predefinedLoadMetricSpecification` when configuring predictive scaling.
  /// More details can be found in the [AWS Auto Scaling API Reference](https://docs.aws.amazon.com/autoscaling/plans/APIReference/API_CustomizedLoadMetricSpecification.html).
  final pulumi.Input<
    ScalingPlanScalingInstructionCustomizedLoadMetricSpecification?
  >?
  customizedLoadMetricSpecification,

  /// Boolean controlling whether dynamic scaling by AWS Auto Scaling is disabled. Defaults to `false`.
  final pulumi.Input<bool?>? disableDynamicScaling,

  /// Maximum capacity of the resource. The exception to this upper limit is if you specify a non-default setting for `predictiveScalingMaxCapacityBehavior`.
  required final pulumi.Input<int> maxCapacity,

  /// Minimum capacity of the resource.
  required final pulumi.Input<int> minCapacity,

  /// Predefined load metric to use for predictive scaling. You must specify either `predefinedLoadMetricSpecification` or `customizedLoadMetricSpecification` when configuring predictive scaling.
  /// More details can be found in the [AWS Auto Scaling API Reference](https://docs.aws.amazon.com/autoscaling/plans/APIReference/API_PredefinedLoadMetricSpecification.html).
  final pulumi.Input<
    ScalingPlanScalingInstructionPredefinedLoadMetricSpecification?
  >?
  predefinedLoadMetricSpecification,

  /// Defines the behavior that should be applied if the forecast capacity approaches or exceeds the maximum capacity specified for the resource.
  /// Valid values: `SetForecastCapacityToMaxCapacity`, `SetMaxCapacityAboveForecastCapacity`, `SetMaxCapacityToForecastCapacity`.
  final pulumi.Input<String?>? predictiveScalingMaxCapacityBehavior,

  /// Size of the capacity buffer to use when the forecast capacity is close to or exceeds the maximum capacity.
  final pulumi.Input<int?>? predictiveScalingMaxCapacityBuffer,

  /// Predictive scaling mode. Valid values: `ForecastAndScale`, `ForecastOnly`.
  final pulumi.Input<String?>? predictiveScalingMode,

  /// ID of the resource. This string consists of the resource type and unique identifier.
  required final pulumi.Input<String> resourceId,

  /// Scalable dimension associated with the resource. Valid values: `autoscaling:autoScalingGroup:DesiredCapacity`, `dynamodb:index:ReadCapacityUnits`, `dynamodb:index:WriteCapacityUnits`, `dynamodb:table:ReadCapacityUnits`, `dynamodb:table:WriteCapacityUnits`, `ecs:service:DesiredCount`, `ec2:spot-fleet-request:TargetCapacity`, `rds:cluster:ReadReplicaCount`.
  required final pulumi.Input<String> scalableDimension,

  /// Controls whether a resource's externally created scaling policies are kept or replaced. Valid values: `KeepExternalPolicies`, `ReplaceExternalPolicies`. Defaults to `KeepExternalPolicies`.
  final pulumi.Input<String?>? scalingPolicyUpdateBehavior,

  /// Amount of time, in seconds, to buffer the run time of scheduled scaling actions when scaling out.
  final pulumi.Input<int?>? scheduledActionBufferTime,

  /// Namespace of the AWS service. Valid values: `autoscaling`, `dynamodb`, `ecs`, `ec2`, `rds`.
  required final pulumi.Input<String> serviceNamespace,

  /// Structure that defines new target tracking configurations. Each of these structures includes a specific scaling metric and a target value for the metric, along with various parameters to use with dynamic scaling.
  /// More details can be found in the [AWS Auto Scaling API Reference](https://docs.aws.amazon.com/autoscaling/plans/APIReference/API_TargetTrackingConfiguration.html).
  required final pulumi.Input<
    List<ScalingPlanScalingInstructionTargetTrackingConfiguration>
  >
  targetTrackingConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customizedLoadMetricSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            ScalingPlanScalingInstructionCustomizedLoadMetricSpecification,
            Map<String, dynamic>
          >(customizedLoadMetricSpecification, (value) => value.toMap()),
      'disableDynamicScaling': ?disableDynamicScaling,
      'maxCapacity': maxCapacity,
      'minCapacity': minCapacity,
      'predefinedLoadMetricSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            ScalingPlanScalingInstructionPredefinedLoadMetricSpecification,
            Map<String, dynamic>
          >(predefinedLoadMetricSpecification, (value) => value.toMap()),
      'predictiveScalingMaxCapacityBehavior':
          ?predictiveScalingMaxCapacityBehavior,
      'predictiveScalingMaxCapacityBuffer': ?predictiveScalingMaxCapacityBuffer,
      'predictiveScalingMode': ?predictiveScalingMode,
      'resourceId': resourceId,
      'scalableDimension': scalableDimension,
      'scalingPolicyUpdateBehavior': ?scalingPolicyUpdateBehavior,
      'scheduledActionBufferTime': ?scheduledActionBufferTime,
      'serviceNamespace': serviceNamespace,
      'targetTrackingConfigurations':
          pulumi.Input.mapInputValue<
            List<ScalingPlanScalingInstructionTargetTrackingConfiguration>,
            List<Map<String, dynamic>>
          >(
            targetTrackingConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ScalingPlanScalingInstructionTargetTrackingConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customizedLoadMetricSpecification: pulumi.decodeOptionalObjectInput(
        map['customizedLoadMetricSpecification'],
        ScalingPlanScalingInstructionCustomizedLoadMetricSpecification.fromMap,
      ),
      disableDynamicScaling: pulumi.decodeOptionalInput(
        map['disableDynamicScaling'],
        pulumi.decodeBool,
      ),
      maxCapacity: pulumi.decodeInput(map['maxCapacity'], pulumi.decodeInt),
      minCapacity: pulumi.decodeInput(map['minCapacity'], pulumi.decodeInt),
      predefinedLoadMetricSpecification: pulumi.decodeOptionalObjectInput(
        map['predefinedLoadMetricSpecification'],
        ScalingPlanScalingInstructionPredefinedLoadMetricSpecification.fromMap,
      ),
      predictiveScalingMaxCapacityBehavior: pulumi.decodeOptionalInput(
        map['predictiveScalingMaxCapacityBehavior'],
        pulumi.decodeString,
      ),
      predictiveScalingMaxCapacityBuffer: pulumi.decodeOptionalInput(
        map['predictiveScalingMaxCapacityBuffer'],
        pulumi.decodeInt,
      ),
      predictiveScalingMode: pulumi.decodeOptionalInput(
        map['predictiveScalingMode'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      scalableDimension: pulumi.decodeInput(
        map['scalableDimension'],
        pulumi.decodeString,
      ),
      scalingPolicyUpdateBehavior: pulumi.decodeOptionalInput(
        map['scalingPolicyUpdateBehavior'],
        pulumi.decodeString,
      ),
      scheduledActionBufferTime: pulumi.decodeOptionalInput(
        map['scheduledActionBufferTime'],
        pulumi.decodeInt,
      ),
      serviceNamespace: pulumi.decodeInput(
        map['serviceNamespace'],
        pulumi.decodeString,
      ),
      targetTrackingConfigurations: pulumi.decodeInput(
        map['targetTrackingConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ScalingPlanScalingInstructionTargetTrackingConfiguration.fromMap,
        ),
      ),
    );
  }
}
