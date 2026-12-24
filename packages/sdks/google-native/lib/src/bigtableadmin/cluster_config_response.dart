// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_autoscaling_config_response.dart';

/// Configuration for a cluster.
class const ClusterConfigResponse({
  /// Autoscaling configuration for this cluster.
  required final pulumi.Input<ClusterAutoscalingConfigResponse>
  clusterAutoscalingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterAutoscalingConfig':
          pulumi.Input.mapInputValue<
            ClusterAutoscalingConfigResponse,
            Map<String, dynamic>
          >(clusterAutoscalingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterAutoscalingConfig: pulumi.decodeObjectInput(
        map['clusterAutoscalingConfig'],
        ClusterAutoscalingConfigResponse.fromMap,
      ),
    );
  }
}
