// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cross_version_object_reference_autoscaling_v2beta2.dart';
import 'metric_identifier_autoscaling_v2beta2.dart';
import 'metric_target_autoscaling_v2beta2.dart';

/// ObjectMetricSource indicates how to scale on a metric describing a kubernetes object (for example, hits-per-second on an Ingress object).
class const ObjectMetricSourceAutoscalingV2beta2({
  required final pulumi.Input<CrossVersionObjectReferenceAutoscalingV2beta2>
  describedObject,

  /// metric identifies the target metric by name and selector
  required final pulumi.Input<MetricIdentifierAutoscalingV2beta2> metric,

  /// target specifies the target value for the given metric
  required final pulumi.Input<MetricTargetAutoscalingV2beta2> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'describedObject':
          pulumi.Input.mapInputValue<
            CrossVersionObjectReferenceAutoscalingV2beta2,
            Map<String, dynamic>
          >(describedObject, (value) => value.toMap()),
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
      describedObject: pulumi.decodeObjectInput(
        map['describedObject'],
        CrossVersionObjectReferenceAutoscalingV2beta2.fromMap,
      ),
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
