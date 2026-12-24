// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_deployment_config_auto_rollback_configuration.dart';
import 'endpoint_deployment_config_blue_green_update_policy.dart';
import 'endpoint_deployment_config_rolling_update_policy.dart';

class const EndpointDeploymentConfig({
  /// Automatic rollback configuration for handling endpoint deployment failures and recovery. See Auto Rollback Configuration.
  final pulumi.Input<EndpointDeploymentConfigAutoRollbackConfiguration?>?
  autoRollbackConfiguration,

  /// Update policy for a blue/green deployment. If this update policy is specified, SageMaker AI creates a new fleet during the deployment while maintaining the old fleet. SageMaker AI flips traffic to the new fleet according to the specified traffic routing configuration. Only one update policy should be used in the deployment configuration. If no update policy is specified, SageMaker AI uses a blue/green deployment strategy with all at once traffic shifting by default. See Blue Green Update Config.
  final pulumi.Input<EndpointDeploymentConfigBlueGreenUpdatePolicy?>?
  blueGreenUpdatePolicy,

  /// Specifies a rolling deployment strategy for updating a SageMaker AI endpoint. See Rolling Update Policy.
  final pulumi.Input<EndpointDeploymentConfigRollingUpdatePolicy?>?
  rollingUpdatePolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRollbackConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointDeploymentConfigAutoRollbackConfiguration,
            Map<String, dynamic>
          >(autoRollbackConfiguration, (value) => value.toMap()),
      'blueGreenUpdatePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointDeploymentConfigBlueGreenUpdatePolicy,
            Map<String, dynamic>
          >(blueGreenUpdatePolicy, (value) => value.toMap()),
      'rollingUpdatePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointDeploymentConfigRollingUpdatePolicy,
            Map<String, dynamic>
          >(rollingUpdatePolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRollbackConfiguration: pulumi.decodeOptionalObjectInput(
        map['autoRollbackConfiguration'],
        EndpointDeploymentConfigAutoRollbackConfiguration.fromMap,
      ),
      blueGreenUpdatePolicy: pulumi.decodeOptionalObjectInput(
        map['blueGreenUpdatePolicy'],
        EndpointDeploymentConfigBlueGreenUpdatePolicy.fromMap,
      ),
      rollingUpdatePolicy: pulumi.decodeOptionalObjectInput(
        map['rollingUpdatePolicy'],
        EndpointDeploymentConfigRollingUpdatePolicy.fromMap,
      ),
    );
  }
}
