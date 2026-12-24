// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_membership_policycontroller_policy_controller_hub_config_deployment_config_container_resources.dart';
import 'feature_membership_policycontroller_policy_controller_hub_config_deployment_config_pod_toleration.dart';

class const FeatureMembershipPolicycontrollerPolicyControllerHubConfigDeploymentConfig({
  /// The name of the component. One of `admission` `audit` or `mutation`
  required final pulumi.Input<String> componentName,

  /// Container resource requirements.
  final pulumi.Input<
    FeatureMembershipPolicycontrollerPolicyControllerHubConfigDeploymentConfigContainerResources?
  >?
  containerResources,

  /// Pod affinity configuration. Possible values: AFFINITY_UNSPECIFIED, NO_AFFINITY, ANTI_AFFINITY
  final pulumi.Input<String?>? podAffinity,

  /// Pod tolerations of node taints.
  final pulumi.Input<
    List<
      FeatureMembershipPolicycontrollerPolicyControllerHubConfigDeploymentConfigPodToleration
    >?
  >?
  podTolerations,

  /// Pod replica count.
  final pulumi.Input<int?>? replicaCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentName': componentName,
      'containerResources':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureMembershipPolicycontrollerPolicyControllerHubConfigDeploymentConfigContainerResources,
            Map<String, dynamic>
          >(containerResources, (value) => value.toMap()),
      'podAffinity': ?podAffinity,
      'podTolerations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              FeatureMembershipPolicycontrollerPolicyControllerHubConfigDeploymentConfigPodToleration
            >,
            List<Map<String, dynamic>>
          >(
            podTolerations,
            (value) =>
                pulumi.Input.encodeList<
                  FeatureMembershipPolicycontrollerPolicyControllerHubConfigDeploymentConfigPodToleration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'replicaCount': ?replicaCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentName: pulumi.decodeInput(
        map['componentName'],
        pulumi.decodeString,
      ),
      containerResources: pulumi.decodeOptionalObjectInput(
        map['containerResources'],
        FeatureMembershipPolicycontrollerPolicyControllerHubConfigDeploymentConfigContainerResources
            .fromMap,
      ),
      podAffinity: pulumi.decodeOptionalInput(
        map['podAffinity'],
        pulumi.decodeString,
      ),
      podTolerations: pulumi.decodeOptionalInput(
        map['podTolerations'],
        (value) => pulumi.decodeObjectList(
          value,
          FeatureMembershipPolicycontrollerPolicyControllerHubConfigDeploymentConfigPodToleration
              .fromMap,
        ),
      ),
      replicaCount: pulumi.decodeOptionalInput(
        map['replicaCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
