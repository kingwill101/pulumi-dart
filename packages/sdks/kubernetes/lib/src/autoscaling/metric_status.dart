// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_resource_metric_status.dart';
import 'external_metric_status.dart';
import 'object_metric_status.dart';
import 'pods_metric_status.dart';
import 'resource_metric_status.dart';

/// MetricStatus describes the last-read state of a single metric.
class const MetricStatus({
  /// containerResource refers to a resource metric (such as those specified in requests and limits) known to Kubernetes describing a single container in each pod in the current scale target (e.g. CPU or memory). Such metrics are built in to Kubernetes, and have special scaling options on top of those available to normal per-pod metrics using the "pods" source.
  final pulumi.Input<ContainerResourceMetricStatus?>? containerResource,

  /// external refers to a global metric that is not associated with any Kubernetes object. It allows autoscaling based on information coming from components running outside of cluster (for example length of queue in cloud messaging service, or QPS from loadbalancer running outside of cluster).
  final pulumi.Input<ExternalMetricStatus?>? external,

  /// object refers to a metric describing a single kubernetes object (for example, hits-per-second on an Ingress object).
  final pulumi.Input<ObjectMetricStatus?>? object_,

  /// pods refers to a metric describing each pod in the current scale target (for example, transactions-processed-per-second).  The values will be averaged together before being compared to the target value.
  final pulumi.Input<PodsMetricStatus?>? pods,

  /// resource refers to a resource metric (such as those specified in requests and limits) known to Kubernetes describing each pod in the current scale target (e.g. CPU or memory). Such metrics are built in to Kubernetes, and have special scaling options on top of those available to normal per-pod metrics using the "pods" source.
  final pulumi.Input<ResourceMetricStatus?>? resource,

  /// type is the type of metric source.  It will be one of "ContainerResource", "External", "Object", "Pods" or "Resource", each corresponds to a matching field in the object.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerResource':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerResourceMetricStatus,
            Map<String, dynamic>
          >(containerResource, (value) => value.toMap()),
      'external':
          ?pulumi.Input.mapOptionalInputValue<
            ExternalMetricStatus,
            Map<String, dynamic>
          >(external, (value) => value.toMap()),
      'object':
          ?pulumi.Input.mapOptionalInputValue<
            ObjectMetricStatus,
            Map<String, dynamic>
          >(object_, (value) => value.toMap()),
      'pods':
          ?pulumi.Input.mapOptionalInputValue<
            PodsMetricStatus,
            Map<String, dynamic>
          >(pods, (value) => value.toMap()),
      'resource':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceMetricStatus,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerResource: pulumi.decodeOptionalObjectInput(
        map['containerResource'],
        ContainerResourceMetricStatus.fromMap,
      ),
      external: pulumi.decodeOptionalObjectInput(
        map['external'],
        ExternalMetricStatus.fromMap,
      ),
      object_: pulumi.decodeOptionalObjectInput(
        map['object'],
        ObjectMetricStatus.fromMap,
      ),
      pods: pulumi.decodeOptionalObjectInput(
        map['pods'],
        PodsMetricStatus.fromMap,
      ),
      resource: pulumi.decodeOptionalObjectInput(
        map['resource'],
        ResourceMetricStatus.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
