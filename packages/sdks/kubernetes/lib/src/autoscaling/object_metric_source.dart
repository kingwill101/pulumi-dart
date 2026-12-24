// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cross_version_object_reference_autoscaling_v2.dart';
import 'metric_identifier.dart';
import 'metric_target.dart';

/// ObjectMetricSource indicates how to scale on a metric describing a kubernetes object (for example, hits-per-second on an Ingress object).
class const ObjectMetricSource({
  /// describedObject specifies the descriptions of a object,such as kind,name apiVersion
  required final pulumi.Input<CrossVersionObjectReferenceAutoscalingV2>
  describedObject,

  /// metric identifies the target metric by name and selector
  required final pulumi.Input<MetricIdentifier> metric,

  /// target specifies the target value for the given metric
  required final pulumi.Input<MetricTarget> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'describedObject':
          pulumi.Input.mapInputValue<
            CrossVersionObjectReferenceAutoscalingV2,
            Map<String, dynamic>
          >(describedObject, (value) => value.toMap()),
      'metric':
          pulumi.Input.mapInputValue<MetricIdentifier, Map<String, dynamic>>(
            metric,
            (value) => value.toMap(),
          ),
      'target': pulumi.Input.mapInputValue<MetricTarget, Map<String, dynamic>>(
        target,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      describedObject: pulumi.decodeObjectInput(
        map['describedObject'],
        CrossVersionObjectReferenceAutoscalingV2.fromMap,
      ),
      metric: pulumi.decodeObjectInput(map['metric'], MetricIdentifier.fromMap),
      target: pulumi.decodeObjectInput(map['target'], MetricTarget.fromMap),
    );
  }
}
