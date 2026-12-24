// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_value_status.dart';

/// ContainerResourceMetricStatus indicates the current value of a resource metric known to Kubernetes, as specified in requests and limits, describing a single container in each pod in the current scale target (e.g. CPU or memory).  Such metrics are built in to Kubernetes, and have special scaling options on top of those available to normal per-pod metrics using the "pods" source.
class const ContainerResourceMetricStatus({
  /// container is the name of the container in the pods of the scaling target
  required final pulumi.Input<String> container,

  /// current contains the current value for the given metric
  required final pulumi.Input<MetricValueStatus> current,

  /// name is the name of the resource in question.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'container': container,
      'current':
          pulumi.Input.mapInputValue<MetricValueStatus, Map<String, dynamic>>(
            current,
            (value) => value.toMap(),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      container: pulumi.decodeInput(map['container'], pulumi.decodeString),
      current: pulumi.decodeObjectInput(
        map['current'],
        MetricValueStatus.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
