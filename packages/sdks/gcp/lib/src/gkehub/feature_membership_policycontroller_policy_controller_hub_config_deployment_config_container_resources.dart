// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_membership_policycontroller_policy_controller_hub_config_deployment_config_container_resources_limits.dart';
import 'feature_membership_policycontroller_policy_controller_hub_config_deployment_config_container_resources_requests.dart';

class const FeatureMembershipPolicycontrollerPolicyControllerHubConfigDeploymentConfigContainerResources({
  /// Limits describes the maximum amount of compute resources allowed for use by the running container.
  final pulumi.Input<
    FeatureMembershipPolicycontrollerPolicyControllerHubConfigDeploymentConfigContainerResourcesLimits?
  >?
  limits,

  /// Requests describes the amount of compute resources reserved for the container by the kube-scheduler.
  final pulumi.Input<
    FeatureMembershipPolicycontrollerPolicyControllerHubConfigDeploymentConfigContainerResourcesRequests?
  >?
  requests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'limits':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureMembershipPolicycontrollerPolicyControllerHubConfigDeploymentConfigContainerResourcesLimits,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'requests':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureMembershipPolicycontrollerPolicyControllerHubConfigDeploymentConfigContainerResourcesRequests,
            Map<String, dynamic>
          >(requests, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      limits: pulumi.decodeOptionalObjectInput(
        map['limits'],
        FeatureMembershipPolicycontrollerPolicyControllerHubConfigDeploymentConfigContainerResourcesLimits
            .fromMap,
      ),
      requests: pulumi.decodeOptionalObjectInput(
        map['requests'],
        FeatureMembershipPolicycontrollerPolicyControllerHubConfigDeploymentConfigContainerResourcesRequests
            .fromMap,
      ),
    );
  }
}
