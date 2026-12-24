// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_feature_fleet_default_member_config_policycontroller_policy_controller_hub_config_deployment_config_container_resource.dart';
import 'get_feature_fleet_default_member_config_policycontroller_policy_controller_hub_config_deployment_config_pod_toleration.dart';

class const GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfig({
  required final pulumi.Input<String> component,

  /// Container resource requirements.
  required final pulumi.Input<
    List<
      GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfigContainerResource
    >
  >
  containerResources,

  /// Pod affinity configuration. Possible values: ["AFFINITY_UNSPECIFIED", "NO_AFFINITY", "ANTI_AFFINITY"]
  required final pulumi.Input<String> podAffinity,

  /// Pod tolerations of node taints.
  required final pulumi.Input<
    List<
      GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfigPodToleration
    >
  >
  podTolerations,

  /// Pod replica count.
  required final pulumi.Input<int> replicaCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'component': component,
      'containerResources':
          pulumi.Input.mapInputValue<
            List<
              GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfigContainerResource
            >,
            List<Map<String, dynamic>>
          >(
            containerResources,
            (value) =>
                pulumi.Input.encodeList<
                  GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfigContainerResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'podAffinity': podAffinity,
      'podTolerations':
          pulumi.Input.mapInputValue<
            List<
              GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfigPodToleration
            >,
            List<Map<String, dynamic>>
          >(
            podTolerations,
            (value) =>
                pulumi.Input.encodeList<
                  GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfigPodToleration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'replicaCount': replicaCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      component: pulumi.decodeInput(map['component'], pulumi.decodeString),
      containerResources: pulumi.decodeInput(
        map['containerResources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfigContainerResource
              .fromMap,
        ),
      ),
      podAffinity: pulumi.decodeInput(map['podAffinity'], pulumi.decodeString),
      podTolerations: pulumi.decodeInput(
        map['podTolerations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfigPodToleration
              .fromMap,
        ),
      ),
      replicaCount: pulumi.decodeInput(map['replicaCount'], pulumi.decodeInt),
    );
  }
}
