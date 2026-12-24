// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_group_blue_green_deployment_config_deployment_ready_option.dart';
import 'deployment_group_blue_green_deployment_config_green_fleet_provisioning_option.dart';
import 'deployment_group_blue_green_deployment_config_terminate_blue_instances_on_deployment_success.dart';

class const DeploymentGroupBlueGreenDeploymentConfig({
  /// Information about the action to take when newly provisioned instances are ready to receive traffic in a blue/green deployment (documented below).
  final pulumi.Input<
    DeploymentGroupBlueGreenDeploymentConfigDeploymentReadyOption?
  >?
  deploymentReadyOption,

  /// Information about how instances are provisioned for a replacement environment in a blue/green deployment (documented below).
  final pulumi.Input<
    DeploymentGroupBlueGreenDeploymentConfigGreenFleetProvisioningOption?
  >?
  greenFleetProvisioningOption,

  /// Information about whether to terminate instances in the original fleet during a blue/green deployment (documented below).
  ///
  /// _Only one `blueGreenDeploymentConfig` is allowed_.
  final pulumi.Input<
    DeploymentGroupBlueGreenDeploymentConfigTerminateBlueInstancesOnDeploymentSuccess?
  >?
  terminateBlueInstancesOnDeploymentSuccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentReadyOption':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentGroupBlueGreenDeploymentConfigDeploymentReadyOption,
            Map<String, dynamic>
          >(deploymentReadyOption, (value) => value.toMap()),
      'greenFleetProvisioningOption':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentGroupBlueGreenDeploymentConfigGreenFleetProvisioningOption,
            Map<String, dynamic>
          >(greenFleetProvisioningOption, (value) => value.toMap()),
      'terminateBlueInstancesOnDeploymentSuccess':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentGroupBlueGreenDeploymentConfigTerminateBlueInstancesOnDeploymentSuccess,
            Map<String, dynamic>
          >(
            terminateBlueInstancesOnDeploymentSuccess,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentReadyOption: pulumi.decodeOptionalObjectInput(
        map['deploymentReadyOption'],
        DeploymentGroupBlueGreenDeploymentConfigDeploymentReadyOption.fromMap,
      ),
      greenFleetProvisioningOption: pulumi.decodeOptionalObjectInput(
        map['greenFleetProvisioningOption'],
        DeploymentGroupBlueGreenDeploymentConfigGreenFleetProvisioningOption
            .fromMap,
      ),
      terminateBlueInstancesOnDeploymentSuccess: pulumi.decodeOptionalObjectInput(
        map['terminateBlueInstancesOnDeploymentSuccess'],
        DeploymentGroupBlueGreenDeploymentConfigTerminateBlueInstancesOnDeploymentSuccess
            .fromMap,
      ),
    );
  }
}
