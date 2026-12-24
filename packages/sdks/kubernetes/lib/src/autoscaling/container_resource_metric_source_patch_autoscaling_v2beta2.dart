// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_target_patch_autoscaling_v2beta2.dart';

/// ContainerResourceMetricSource indicates how to scale on a resource metric known to Kubernetes, as specified in requests and limits, describing each pod in the current scale target (e.g. CPU or memory).  The values will be averaged together before being compared to the target.  Such metrics are built in to Kubernetes, and have special scaling options on top of those available to normal per-pod metrics using the "pods" source.  Only one "target" type should be set.
class const ContainerResourceMetricSourcePatchAutoscalingV2beta2({
  /// container is the name of the container in the pods of the scaling target
  final pulumi.Input<String?>? container,

  /// name is the name of the resource in question.
  final pulumi.Input<String?>? name,

  /// target specifies the target value for the given metric
  final pulumi.Input<MetricTargetPatchAutoscalingV2beta2?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'container': ?container,
      'name': ?name,
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            MetricTargetPatchAutoscalingV2beta2,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      container: pulumi.decodeOptionalInput(
        map['container'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        MetricTargetPatchAutoscalingV2beta2.fromMap,
      ),
    );
  }
}
