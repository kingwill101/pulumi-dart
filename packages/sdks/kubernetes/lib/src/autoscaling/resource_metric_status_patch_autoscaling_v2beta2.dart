// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_value_status_patch_autoscaling_v2beta2.dart';

/// ResourceMetricStatus indicates the current value of a resource metric known to Kubernetes, as specified in requests and limits, describing each pod in the current scale target (e.g. CPU or memory).  Such metrics are built in to Kubernetes, and have special scaling options on top of those available to normal per-pod metrics using the "pods" source.
class const ResourceMetricStatusPatchAutoscalingV2beta2({
  /// current contains the current value for the given metric
  final pulumi.Input<MetricValueStatusPatchAutoscalingV2beta2?>? current,

  /// Name is the name of the resource in question.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'current':
          ?pulumi.Input.mapOptionalInputValue<
            MetricValueStatusPatchAutoscalingV2beta2,
            Map<String, dynamic>
          >(current, (value) => value.toMap()),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      current: pulumi.decodeOptionalObjectInput(
        map['current'],
        MetricValueStatusPatchAutoscalingV2beta2.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
