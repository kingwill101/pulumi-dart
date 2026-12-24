// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cross_version_object_reference_patch_autoscaling_v2beta2.dart';
import 'metric_identifier_patch_autoscaling_v2beta2.dart';
import 'metric_target_patch_autoscaling_v2beta2.dart';

/// ObjectMetricSource indicates how to scale on a metric describing a kubernetes object (for example, hits-per-second on an Ingress object).
class const ObjectMetricSourcePatchAutoscalingV2beta2({
  final pulumi.Input<CrossVersionObjectReferencePatchAutoscalingV2beta2?>?
  describedObject,

  /// metric identifies the target metric by name and selector
  final pulumi.Input<MetricIdentifierPatchAutoscalingV2beta2?>? metric,

  /// target specifies the target value for the given metric
  final pulumi.Input<MetricTargetPatchAutoscalingV2beta2?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'describedObject':
          ?pulumi.Input.mapOptionalInputValue<
            CrossVersionObjectReferencePatchAutoscalingV2beta2,
            Map<String, dynamic>
          >(describedObject, (value) => value.toMap()),
      'metric':
          ?pulumi.Input.mapOptionalInputValue<
            MetricIdentifierPatchAutoscalingV2beta2,
            Map<String, dynamic>
          >(metric, (value) => value.toMap()),
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            MetricTargetPatchAutoscalingV2beta2,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      describedObject: pulumi.decodeOptionalObjectInput(
        map['describedObject'],
        CrossVersionObjectReferencePatchAutoscalingV2beta2.fromMap,
      ),
      metric: pulumi.decodeOptionalObjectInput(
        map['metric'],
        MetricIdentifierPatchAutoscalingV2beta2.fromMap,
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        MetricTargetPatchAutoscalingV2beta2.fromMap,
      ),
    );
  }
}
