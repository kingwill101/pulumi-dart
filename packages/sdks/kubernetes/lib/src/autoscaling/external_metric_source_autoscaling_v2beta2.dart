// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_identifier_autoscaling_v2beta2.dart';
import 'metric_target_autoscaling_v2beta2.dart';

/// ExternalMetricSource indicates how to scale on a metric not associated with any Kubernetes object (for example length of queue in cloud messaging service, or QPS from loadbalancer running outside of cluster).
class const ExternalMetricSourceAutoscalingV2beta2({
  /// metric identifies the target metric by name and selector
  required final pulumi.Input<MetricIdentifierAutoscalingV2beta2> metric,

  /// target specifies the target value for the given metric
  required final pulumi.Input<MetricTargetAutoscalingV2beta2> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metric':
          pulumi.Input.mapInputValue<
            MetricIdentifierAutoscalingV2beta2,
            Map<String, dynamic>
          >(metric, (value) => value.toMap()),
      'target':
          pulumi.Input.mapInputValue<
            MetricTargetAutoscalingV2beta2,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metric: pulumi.decodeObjectInput(
        map['metric'],
        MetricIdentifierAutoscalingV2beta2.fromMap,
      ),
      target: pulumi.decodeObjectInput(
        map['target'],
        MetricTargetAutoscalingV2beta2.fromMap,
      ),
    );
  }
}
