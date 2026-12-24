// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cross_version_object_reference_autoscaling_v2.dart';
import 'metric_identifier.dart';
import 'metric_value_status.dart';

/// ObjectMetricStatus indicates the current value of a metric describing a kubernetes object (for example, hits-per-second on an Ingress object).
class const ObjectMetricStatus({
  /// current contains the current value for the given metric
  required final pulumi.Input<MetricValueStatus> current,

  /// describedObject specifies the descriptions of a object,such as kind,name apiVersion
  required final pulumi.Input<CrossVersionObjectReferenceAutoscalingV2>
  describedObject,

  /// metric identifies the target metric by name and selector
  required final pulumi.Input<MetricIdentifier> metric,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'current':
          pulumi.Input.mapInputValue<MetricValueStatus, Map<String, dynamic>>(
            current,
            (value) => value.toMap(),
          ),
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      current: pulumi.decodeObjectInput(
        map['current'],
        MetricValueStatus.fromMap,
      ),
      describedObject: pulumi.decodeObjectInput(
        map['describedObject'],
        CrossVersionObjectReferenceAutoscalingV2.fromMap,
      ),
      metric: pulumi.decodeObjectInput(map['metric'], MetricIdentifier.fromMap),
    );
  }
}
