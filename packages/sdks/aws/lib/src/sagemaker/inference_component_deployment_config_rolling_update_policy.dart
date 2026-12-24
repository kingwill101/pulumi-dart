// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inference_component_deployment_config_rolling_update_policy_maximum_batch_size.dart';
import 'inference_component_deployment_config_rolling_update_policy_rollback_maximum_batch_size.dart';

class const InferenceComponentDeploymentConfigRollingUpdatePolicy({
  /// Batch size for each rolling step. See `maximumBatchSize` and `rollbackMaximumBatchSize` Block.
  required final pulumi.Input<
    InferenceComponentDeploymentConfigRollingUpdatePolicyMaximumBatchSize
  >
  maximumBatchSize,

  /// Time limit for the total deployment. Valid values are between `600` and `28800`.
  final pulumi.Input<int?>? maximumExecutionTimeoutInSeconds,

  /// Batch size for a rollback. See `maximumBatchSize` and `rollbackMaximumBatchSize` Block.
  final pulumi.Input<
    InferenceComponentDeploymentConfigRollingUpdatePolicyRollbackMaximumBatchSize?
  >?
  rollbackMaximumBatchSize,

  /// Length of the baking period in seconds. Valid values: `0`-`3600`.
  required final pulumi.Input<int> waitIntervalInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maximumBatchSize':
          pulumi.Input.mapInputValue<
            InferenceComponentDeploymentConfigRollingUpdatePolicyMaximumBatchSize,
            Map<String, dynamic>
          >(maximumBatchSize, (value) => value.toMap()),
      'maximumExecutionTimeoutInSeconds': ?maximumExecutionTimeoutInSeconds,
      'rollbackMaximumBatchSize':
          ?pulumi.Input.mapOptionalInputValue<
            InferenceComponentDeploymentConfigRollingUpdatePolicyRollbackMaximumBatchSize,
            Map<String, dynamic>
          >(rollbackMaximumBatchSize, (value) => value.toMap()),
      'waitIntervalInSeconds': waitIntervalInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maximumBatchSize: pulumi.decodeObjectInput(
        map['maximumBatchSize'],
        InferenceComponentDeploymentConfigRollingUpdatePolicyMaximumBatchSize
            .fromMap,
      ),
      maximumExecutionTimeoutInSeconds: pulumi.decodeOptionalInput(
        map['maximumExecutionTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
      rollbackMaximumBatchSize: pulumi.decodeOptionalObjectInput(
        map['rollbackMaximumBatchSize'],
        InferenceComponentDeploymentConfigRollingUpdatePolicyRollbackMaximumBatchSize
            .fromMap,
      ),
      waitIntervalInSeconds: pulumi.decodeInput(
        map['waitIntervalInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
