// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_deployment_configuration_lifecycle_hook_timeout_configuration.dart';

class const GetServiceDeploymentConfigurationLifecycleHook({
  /// Additional details for the hook
  required final pulumi.Input<String> hookDetails,

  /// ARN of the Lambda function to invoke (empty for `PAUSE` hooks)
  required final pulumi.Input<String> hookTargetArn,

  /// Deployment stages when hook is invoked
  required final pulumi.Input<List<String>> lifecycleStages,

  /// ARN of the IAM role that allows ECS to manage the target groups.
  required final pulumi.Input<String> roleArn,

  /// Type of hook target (`AWS_LAMBDA` or `PAUSE`)
  required final pulumi.Input<String> targetType,

  /// Timeout configuration for `PAUSE` hooks. See `timeoutConfiguration` Block for details.
  required final pulumi.Input<
    List<GetServiceDeploymentConfigurationLifecycleHookTimeoutConfiguration>
  >
  timeoutConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hookDetails': hookDetails,
      'hookTargetArn': hookTargetArn,
      'lifecycleStages': lifecycleStages,
      'roleArn': roleArn,
      'targetType': targetType,
      'timeoutConfigurations':
          pulumi.Input.mapInputValue<
            List<
              GetServiceDeploymentConfigurationLifecycleHookTimeoutConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            timeoutConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceDeploymentConfigurationLifecycleHookTimeoutConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hookDetails: pulumi.decodeInput(map['hookDetails'], pulumi.decodeString),
      hookTargetArn: pulumi.decodeInput(
        map['hookTargetArn'],
        pulumi.decodeString,
      ),
      lifecycleStages: pulumi.decodeInput(
        map['lifecycleStages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      targetType: pulumi.decodeInput(map['targetType'], pulumi.decodeString),
      timeoutConfigurations: pulumi.decodeInput(
        map['timeoutConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceDeploymentConfigurationLifecycleHookTimeoutConfiguration
              .fromMap,
        ),
      ),
    );
  }
}
