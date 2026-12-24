// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_versions_cluster_version_control_plane_scaling_tier_control_plane_component_config_override_kube_controller_manager_config_horizontal_pod_autoscaler_controller_config.dart';
import 'get_cluster_versions_cluster_version_control_plane_scaling_tier_control_plane_component_config_override_kube_controller_manager_config_pod_gc_controller_config.dart';

class const GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeControllerManagerConfig({
  /// HPA controller configuration defaults and constraints.
  required final pulumi.Input<
    List<
      GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeControllerManagerConfigHorizontalPodAutoscalerControllerConfig
    >
  >
  horizontalPodAutoscalerControllerConfigs,

  /// Pod garbage collection controller configuration defaults and constraints.
  required final pulumi.Input<
    List<
      GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeControllerManagerConfigPodGcControllerConfig
    >
  >
  podGcControllerConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'horizontalPodAutoscalerControllerConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeControllerManagerConfigHorizontalPodAutoscalerControllerConfig
            >,
            List<Map<String, dynamic>>
          >(
            horizontalPodAutoscalerControllerConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeControllerManagerConfigHorizontalPodAutoscalerControllerConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'podGcControllerConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeControllerManagerConfigPodGcControllerConfig
            >,
            List<Map<String, dynamic>>
          >(
            podGcControllerConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeControllerManagerConfigPodGcControllerConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      horizontalPodAutoscalerControllerConfigs: pulumi.decodeInput(
        map['horizontalPodAutoscalerControllerConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeControllerManagerConfigHorizontalPodAutoscalerControllerConfig
              .fromMap,
        ),
      ),
      podGcControllerConfigs: pulumi.decodeInput(
        map['podGcControllerConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeControllerManagerConfigPodGcControllerConfig
              .fromMap,
        ),
      ),
    );
  }
}
