// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_deployment_configuration_lifecycle_hook_timeout_configuration.dart';

class const ServiceDeploymentConfigurationLifecycleHook({
  /// Custom parameters that Amazon ECS will pass to the hook target invocations (such as a Lambda function).
  final pulumi.Input<String?>? hookDetails,

  /// ARN of the Lambda function to invoke for the lifecycle hook. Required when `targetType` is `AWS_LAMBDA`. Not used when `targetType` is `PAUSE`.
  final pulumi.Input<String?>? hookTargetArn,

  /// Stages during the deployment when the hook should be invoked. Valid values: `RECONCILE_SERVICE`, `PRE_SCALE_UP`, `POST_SCALE_UP`, `TEST_TRAFFIC_SHIFT`, `POST_TEST_TRAFFIC_SHIFT`, `PRE_PRODUCTION_TRAFFIC_SHIFT`, `PRODUCTION_TRAFFIC_SHIFT`, `POST_PRODUCTION_TRAFFIC_SHIFT`.
  required final pulumi.Input<List<String>> lifecycleStages,

  /// ARN of the IAM role that grants the service permission to invoke the Lambda function. Required when `targetType` is `AWS_LAMBDA`. Not used when `targetType` is `PAUSE`.
  final pulumi.Input<String?>? roleArn,

  /// Type of hook target. Valid values: `AWS_LAMBDA`, `PAUSE`. Default: `AWS_LAMBDA`. `PAUSE` hooks cannot use the `TEST_TRAFFIC_SHIFT` or `PRODUCTION_TRAFFIC_SHIFT` lifecycle stages.
  final pulumi.Input<String?>? targetType,

  /// Configuration block defining the timeout behavior for a `PAUSE` hook. Only valid when `targetType` is `PAUSE`. See below.
  final pulumi.Input<
    ServiceDeploymentConfigurationLifecycleHookTimeoutConfiguration?
  >?
  timeoutConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hookDetails': ?hookDetails,
      'hookTargetArn': ?hookTargetArn,
      'lifecycleStages': lifecycleStages,
      'roleArn': ?roleArn,
      'targetType': ?targetType,
      'timeoutConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceDeploymentConfigurationLifecycleHookTimeoutConfiguration,
            Map<String, dynamic>
          >(timeoutConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hookDetails: pulumi.decodeOptionalInput(
        map['hookDetails'],
        pulumi.decodeString,
      ),
      hookTargetArn: pulumi.decodeOptionalInput(
        map['hookTargetArn'],
        pulumi.decodeString,
      ),
      lifecycleStages: pulumi.decodeInput(
        map['lifecycleStages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      targetType: pulumi.decodeOptionalInput(
        map['targetType'],
        pulumi.decodeString,
      ),
      timeoutConfiguration: pulumi.decodeOptionalObjectInput(
        map['timeoutConfiguration'],
        ServiceDeploymentConfigurationLifecycleHookTimeoutConfiguration.fromMap,
      ),
    );
  }
}
