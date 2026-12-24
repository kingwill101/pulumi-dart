// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_cluster_workload_auto_scaler_profile_keda_response.dart';
import 'managed_cluster_workload_auto_scaler_profile_vertical_pod_autoscaler_response.dart';

/// Workload Auto-scaler profile for the managed cluster.
class const ManagedClusterWorkloadAutoScalerProfileResponse({
  /// KEDA (Kubernetes Event-driven Autoscaling) settings for the workload auto-scaler profile.
  final pulumi.Input<ManagedClusterWorkloadAutoScalerProfileKedaResponse?>?
  keda,

  /// VPA (Vertical Pod Autoscaler) settings for the workload auto-scaler profile.
  final pulumi.Input<
    ManagedClusterWorkloadAutoScalerProfileVerticalPodAutoscalerResponse?
  >?
  verticalPodAutoscaler,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keda':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterWorkloadAutoScalerProfileKedaResponse,
            Map<String, dynamic>
          >(keda, (value) => value.toMap()),
      'verticalPodAutoscaler':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterWorkloadAutoScalerProfileVerticalPodAutoscalerResponse,
            Map<String, dynamic>
          >(verticalPodAutoscaler, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keda: pulumi.decodeOptionalObjectInput(
        map['keda'],
        ManagedClusterWorkloadAutoScalerProfileKedaResponse.fromMap,
      ),
      verticalPodAutoscaler: pulumi.decodeOptionalObjectInput(
        map['verticalPodAutoscaler'],
        ManagedClusterWorkloadAutoScalerProfileVerticalPodAutoscalerResponse
            .fromMap,
      ),
    );
  }
}
