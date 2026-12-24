// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_kube_controller_manager_config_horizontal_pod_autoscaler_controller_config.dart';
import 'get_cluster_kube_controller_manager_config_pod_gc_controller_config.dart';

class const GetClusterKubeControllerManagerConfig({
  /// Configuration for the horizontal pod autoscaler controller.
  required final pulumi.Input<
    List<
      GetClusterKubeControllerManagerConfigHorizontalPodAutoscalerControllerConfig
    >
  >
  horizontalPodAutoscalerControllerConfigs,

  /// Configuration for the pod garbage collection controller.
  required final pulumi.Input<
    List<GetClusterKubeControllerManagerConfigPodGcControllerConfig>
  >
  podGcControllerConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'horizontalPodAutoscalerControllerConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetClusterKubeControllerManagerConfigHorizontalPodAutoscalerControllerConfig
            >,
            List<Map<String, dynamic>>
          >(
            horizontalPodAutoscalerControllerConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterKubeControllerManagerConfigHorizontalPodAutoscalerControllerConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'podGcControllerConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterKubeControllerManagerConfigPodGcControllerConfig>,
            List<Map<String, dynamic>>
          >(
            podGcControllerConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterKubeControllerManagerConfigPodGcControllerConfig,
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
          GetClusterKubeControllerManagerConfigHorizontalPodAutoscalerControllerConfig
              .fromMap,
        ),
      ),
      podGcControllerConfigs: pulumi.decodeInput(
        map['podGcControllerConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterKubeControllerManagerConfigPodGcControllerConfig.fromMap,
        ),
      ),
    );
  }
}
