// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cross_version_object_reference_patch_autoscaling_v2.dart';
import 'metric_identifier_patch.dart';
import 'metric_value_status_patch.dart';

/// ObjectMetricStatus indicates the current value of a metric describing a kubernetes object (for example, hits-per-second on an Ingress object).
class const ObjectMetricStatusPatch({
  /// current contains the current value for the given metric
  final pulumi.Input<MetricValueStatusPatch?>? current,

  /// describedObject specifies the descriptions of a object,such as kind,name apiVersion
  final pulumi.Input<CrossVersionObjectReferencePatchAutoscalingV2?>?
  describedObject,

  /// metric identifies the target metric by name and selector
  final pulumi.Input<MetricIdentifierPatch?>? metric,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'current':
          ?pulumi.Input.mapOptionalInputValue<
            MetricValueStatusPatch,
            Map<String, dynamic>
          >(current, (value) => value.toMap()),
      'describedObject':
          ?pulumi.Input.mapOptionalInputValue<
            CrossVersionObjectReferencePatchAutoscalingV2,
            Map<String, dynamic>
          >(describedObject, (value) => value.toMap()),
      'metric':
          ?pulumi.Input.mapOptionalInputValue<
            MetricIdentifierPatch,
            Map<String, dynamic>
          >(metric, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      current: pulumi.decodeOptionalObjectInput(
        map['current'],
        MetricValueStatusPatch.fromMap,
      ),
      describedObject: pulumi.decodeOptionalObjectInput(
        map['describedObject'],
        CrossVersionObjectReferencePatchAutoscalingV2.fromMap,
      ),
      metric: pulumi.decodeOptionalObjectInput(
        map['metric'],
        MetricIdentifierPatch.fromMap,
      ),
    );
  }
}
