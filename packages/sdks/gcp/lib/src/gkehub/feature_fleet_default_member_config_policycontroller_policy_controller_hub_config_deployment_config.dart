// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_fleet_default_member_config_policycontroller_policy_controller_hub_config_deployment_config_container_resources.dart';
import 'feature_fleet_default_member_config_policycontroller_policy_controller_hub_config_deployment_config_pod_toleration.dart';

class const FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfig({
  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> component,

  /// Container resource requirements.
  /// Structure is documented below.
  final pulumi.Input<
    FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfigContainerResources?
  >?
  containerResources,

  /// Pod affinity configuration.
  /// Possible values are: `AFFINITY_UNSPECIFIED`, `NO_AFFINITY`, `ANTI_AFFINITY`.
  final pulumi.Input<String?>? podAffinity,

  /// Pod tolerations of node taints.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfigPodToleration
    >?
  >?
  podTolerations,

  /// Pod replica count.
  final pulumi.Input<int?>? replicaCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'component': component,
      'containerResources':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfigContainerResources,
            Map<String, dynamic>
          >(containerResources, (value) => value.toMap()),
      'podAffinity': ?podAffinity,
      'podTolerations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfigPodToleration
            >,
            List<Map<String, dynamic>>
          >(
            podTolerations,
            (value) =>
                pulumi.Input.encodeList<
                  FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfigPodToleration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'replicaCount': ?replicaCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      component: pulumi.decodeInput(map['component'], pulumi.decodeString),
      containerResources: pulumi.decodeOptionalObjectInput(
        map['containerResources'],
        FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfigContainerResources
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
          FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfigPodToleration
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
