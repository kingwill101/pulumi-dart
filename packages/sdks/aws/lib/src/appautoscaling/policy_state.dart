// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_predictive_scaling_policy_configuration.dart';
import 'policy_step_scaling_policy_configuration.dart';
import 'policy_target_tracking_scaling_policy_configuration.dart';

/// Input properties used for looking up and filtering Policy resources.
class const PolicyState({
  /// List of CloudWatch alarm ARNs associated with the scaling policy.
  final pulumi.Input<List<String>?>? alarmArns,

  /// ARN assigned by AWS to the scaling policy.
  final pulumi.Input<String?>? arn,

  /// Name of the policy. Must be between 1 and 255 characters in length.
  final pulumi.Input<String?>? name,

  /// Policy type. Valid values are `StepScaling`, `TargetTrackingScaling`, and `PredictiveScaling`. Defaults to `StepScaling`. Certain services only support only one policy type. For more information see the [Target Tracking Scaling Policies](https://docs.aws.amazon.com/autoscaling/application/userguide/application-auto-scaling-target-tracking.html), [Step Scaling Policies](https://docs.aws.amazon.com/autoscaling/application/userguide/application-auto-scaling-step-scaling-policies.html), and [Predictive Scaling](https://docs.aws.amazon.com/autoscaling/application/userguide/application-auto-scaling-predictive-scaling.html) documentation.
  final pulumi.Input<String?>? policyType,

  /// Predictive scaling policy configuration, requires `policyType = "PredictiveScaling"`. See supported fields below.
  final pulumi.Input<PolicyPredictiveScalingPolicyConfiguration?>?
  predictiveScalingPolicyConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Resource type and unique identifier string for the resource associated with the scaling policy. Documentation can be found in the `ResourceId` parameter at: [AWS Application Auto Scaling API Reference](https://docs.aws.amazon.com/autoscaling/application/APIReference/API_RegisterScalableTarget.html)
  final pulumi.Input<String?>? resourceId,

  /// Scalable dimension of the scalable target. Documentation can be found in the `ScalableDimension` parameter at: [AWS Application Auto Scaling API Reference](https://docs.aws.amazon.com/autoscaling/application/APIReference/API_RegisterScalableTarget.html)
  final pulumi.Input<String?>? scalableDimension,

  /// AWS service namespace of the scalable target. Documentation can be found in the `ServiceNamespace` parameter at: [AWS Application Auto Scaling API Reference](https://docs.aws.amazon.com/autoscaling/application/APIReference/API_RegisterScalableTarget.html)
  final pulumi.Input<String?>? serviceNamespace,

  /// Step scaling policy configuration, requires `policyType = "StepScaling"` (default). See supported fields below.
  final pulumi.Input<PolicyStepScalingPolicyConfiguration?>?
  stepScalingPolicyConfiguration,

  /// Target tracking policy configuration, requires `policyType = "TargetTrackingScaling"`. See supported fields below.
  final pulumi.Input<PolicyTargetTrackingScalingPolicyConfiguration?>?
  targetTrackingScalingPolicyConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alarmArns': ?alarmArns,
      'arn': ?arn,
      'name': ?name,
      'policyType': ?policyType,
      'predictiveScalingPolicyConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyPredictiveScalingPolicyConfiguration,
            Map<String, dynamic>
          >(predictiveScalingPolicyConfiguration, (value) => value.toMap()),
      'region': ?region,
      'resourceId': ?resourceId,
      'scalableDimension': ?scalableDimension,
      'serviceNamespace': ?serviceNamespace,
      'stepScalingPolicyConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyStepScalingPolicyConfiguration,
            Map<String, dynamic>
          >(stepScalingPolicyConfiguration, (value) => value.toMap()),
      'targetTrackingScalingPolicyConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyTargetTrackingScalingPolicyConfiguration,
            Map<String, dynamic>
          >(targetTrackingScalingPolicyConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alarmArns: pulumi.decodeOptionalInput(
        map['alarmArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyType: pulumi.decodeOptionalInput(
        map['policyType'],
        pulumi.decodeString,
      ),
      predictiveScalingPolicyConfiguration: pulumi.decodeOptionalObjectInput(
        map['predictiveScalingPolicyConfiguration'],
        PolicyPredictiveScalingPolicyConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      scalableDimension: pulumi.decodeOptionalInput(
        map['scalableDimension'],
        pulumi.decodeString,
      ),
      serviceNamespace: pulumi.decodeOptionalInput(
        map['serviceNamespace'],
        pulumi.decodeString,
      ),
      stepScalingPolicyConfiguration: pulumi.decodeOptionalObjectInput(
        map['stepScalingPolicyConfiguration'],
        PolicyStepScalingPolicyConfiguration.fromMap,
      ),
      targetTrackingScalingPolicyConfiguration: pulumi
          .decodeOptionalObjectInput(
            map['targetTrackingScalingPolicyConfiguration'],
            PolicyTargetTrackingScalingPolicyConfiguration.fromMap,
          ),
    );
  }
}
