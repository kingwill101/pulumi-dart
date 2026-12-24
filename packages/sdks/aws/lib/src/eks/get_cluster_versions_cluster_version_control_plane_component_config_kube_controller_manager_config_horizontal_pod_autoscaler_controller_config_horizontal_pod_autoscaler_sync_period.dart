// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_versions_cluster_version_control_plane_component_config_kube_controller_manager_config_horizontal_pod_autoscaler_controller_config_horizontal_pod_autoscaler_sync_period_constraint.dart';

class const GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeControllerManagerConfigHorizontalPodAutoscalerControllerConfigHorizontalPodAutoscalerSyncPeriod({
  /// Scoring strategy constraints.
  required final pulumi.Input<
    List<
      GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeControllerManagerConfigHorizontalPodAutoscalerControllerConfigHorizontalPodAutoscalerSyncPeriodConstraint
    >
  >
  constraints,

  /// Default scoring strategy (`type`, `resources`).
  required final pulumi.Input<String> defaultValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'constraints':
          pulumi.Input.mapInputValue<
            List<
              GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeControllerManagerConfigHorizontalPodAutoscalerControllerConfigHorizontalPodAutoscalerSyncPeriodConstraint
            >,
            List<Map<String, dynamic>>
          >(
            constraints,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeControllerManagerConfigHorizontalPodAutoscalerControllerConfigHorizontalPodAutoscalerSyncPeriodConstraint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultValue': defaultValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      constraints: pulumi.decodeInput(
        map['constraints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeControllerManagerConfigHorizontalPodAutoscalerControllerConfigHorizontalPodAutoscalerSyncPeriodConstraint
              .fromMap,
        ),
      ),
      defaultValue: pulumi.decodeInput(
        map['defaultValue'],
        pulumi.decodeString,
      ),
    );
  }
}
