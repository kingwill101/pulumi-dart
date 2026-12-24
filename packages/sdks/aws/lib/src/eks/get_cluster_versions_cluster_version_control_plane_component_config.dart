// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_versions_cluster_version_control_plane_component_config_kube_api_server_config.dart';
import 'get_cluster_versions_cluster_version_control_plane_component_config_kube_controller_manager_config.dart';
import 'get_cluster_versions_cluster_version_control_plane_component_config_kube_scheduler_config.dart';

class const GetClusterVersionsClusterVersionControlPlaneComponentConfig({
  /// Kubernetes API server configuration defaults and constraints.
  required final pulumi.Input<
    List<
      GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeApiServerConfig
    >
  >
  kubeApiServerConfigs,

  /// Kubernetes controller manager configuration defaults and constraints.
  required final pulumi.Input<
    List<
      GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeControllerManagerConfig
    >
  >
  kubeControllerManagerConfigs,

  /// Kubernetes scheduler configuration defaults and constraints.
  required final pulumi.Input<
    List<
      GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeSchedulerConfig
    >
  >
  kubeSchedulerConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubeApiServerConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeApiServerConfig
            >,
            List<Map<String, dynamic>>
          >(
            kubeApiServerConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeApiServerConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kubeControllerManagerConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeControllerManagerConfig
            >,
            List<Map<String, dynamic>>
          >(
            kubeControllerManagerConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeControllerManagerConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kubeSchedulerConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeSchedulerConfig
            >,
            List<Map<String, dynamic>>
          >(
            kubeSchedulerConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeSchedulerConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubeApiServerConfigs: pulumi.decodeInput(
        map['kubeApiServerConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeApiServerConfig
              .fromMap,
        ),
      ),
      kubeControllerManagerConfigs: pulumi.decodeInput(
        map['kubeControllerManagerConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeControllerManagerConfig
              .fromMap,
        ),
      ),
      kubeSchedulerConfigs: pulumi.decodeInput(
        map['kubeSchedulerConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeSchedulerConfig
              .fromMap,
        ),
      ),
    );
  }
}
