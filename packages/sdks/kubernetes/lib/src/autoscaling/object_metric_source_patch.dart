// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cross_version_object_reference_patch_autoscaling_v2.dart';
import 'metric_identifier_patch.dart';
import 'metric_target_patch.dart';

/// ObjectMetricSource indicates how to scale on a metric describing a kubernetes object (for example, hits-per-second on an Ingress object).
class const ObjectMetricSourcePatch({
  /// describedObject specifies the descriptions of a object,such as kind,name apiVersion
  final pulumi.Input<CrossVersionObjectReferencePatchAutoscalingV2?>?
  describedObject,

  /// metric identifies the target metric by name and selector
  final pulumi.Input<MetricIdentifierPatch?>? metric,

  /// target specifies the target value for the given metric
  final pulumi.Input<MetricTargetPatch?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            MetricTargetPatch,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      describedObject: pulumi.decodeOptionalObjectInput(
        map['describedObject'],
        CrossVersionObjectReferencePatchAutoscalingV2.fromMap,
      ),
      metric: pulumi.decodeOptionalObjectInput(
        map['metric'],
        MetricIdentifierPatch.fromMap,
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        MetricTargetPatch.fromMap,
      ),
    );
  }
}
