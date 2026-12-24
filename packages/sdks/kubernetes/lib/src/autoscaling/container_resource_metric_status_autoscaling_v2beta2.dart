// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_value_status_autoscaling_v2beta2.dart';

/// ContainerResourceMetricStatus indicates the current value of a resource metric known to Kubernetes, as specified in requests and limits, describing a single container in each pod in the current scale target (e.g. CPU or memory).  Such metrics are built in to Kubernetes, and have special scaling options on top of those available to normal per-pod metrics using the "pods" source.
class const ContainerResourceMetricStatusAutoscalingV2beta2({
  /// Container is the name of the container in the pods of the scaling target
  required final pulumi.Input<String> container,

  /// current contains the current value for the given metric
  required final pulumi.Input<MetricValueStatusAutoscalingV2beta2> current,

  /// Name is the name of the resource in question.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'container': container,
      'current':
          pulumi.Input.mapInputValue<
            MetricValueStatusAutoscalingV2beta2,
            Map<String, dynamic>
          >(current, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      container: pulumi.decodeInput(map['container'], pulumi.decodeString),
      current: pulumi.decodeObjectInput(
        map['current'],
        MetricValueStatusAutoscalingV2beta2.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
