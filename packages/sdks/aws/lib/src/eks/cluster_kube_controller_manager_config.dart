// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_kube_controller_manager_config_horizontal_pod_autoscaler_controller_config.dart';
import 'cluster_kube_controller_manager_config_pod_gc_controller_config.dart';

class const ClusterKubeControllerManagerConfig({
  /// Configuration block for the horizontal pod autoscaler controller. Detailed below.
  final pulumi.Input<
    ClusterKubeControllerManagerConfigHorizontalPodAutoscalerControllerConfig?
  >?
  horizontalPodAutoscalerControllerConfig,

  /// Configuration block for the pod garbage collection controller. Detailed below.
  ///
  /// &gt; **NOTE:** The `horizontalPodAutoscalerControllerConfig` requires a Provisioned Control Plane scaling tier (e.g., `tier-xl` or higher). It cannot be configured on clusters using the `standard` tier.
  final pulumi.Input<ClusterKubeControllerManagerConfigPodGcControllerConfig?>?
  podGcControllerConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'horizontalPodAutoscalerControllerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterKubeControllerManagerConfigHorizontalPodAutoscalerControllerConfig,
            Map<String, dynamic>
          >(horizontalPodAutoscalerControllerConfig, (value) => value.toMap()),
      'podGcControllerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterKubeControllerManagerConfigPodGcControllerConfig,
            Map<String, dynamic>
          >(podGcControllerConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      horizontalPodAutoscalerControllerConfig: pulumi.decodeOptionalObjectInput(
        map['horizontalPodAutoscalerControllerConfig'],
        ClusterKubeControllerManagerConfigHorizontalPodAutoscalerControllerConfig
            .fromMap,
      ),
      podGcControllerConfig: pulumi.decodeOptionalObjectInput(
        map['podGcControllerConfig'],
        ClusterKubeControllerManagerConfigPodGcControllerConfig.fromMap,
      ),
    );
  }
}
