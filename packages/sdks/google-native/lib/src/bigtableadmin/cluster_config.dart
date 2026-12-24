// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_autoscaling_config.dart';

/// Configuration for a cluster.
class const ClusterConfig({
  /// Autoscaling configuration for this cluster.
  final pulumi.Input<ClusterAutoscalingConfig?>? clusterAutoscalingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterAutoscalingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterAutoscalingConfig,
            Map<String, dynamic>
          >(clusterAutoscalingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterAutoscalingConfig: pulumi.decodeOptionalObjectInput(
        map['clusterAutoscalingConfig'],
        ClusterAutoscalingConfig.fromMap,
      ),
    );
  }
}
