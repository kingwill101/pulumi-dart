// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_open_monitoring_prometheus_jmx_exporter.dart';
import 'cluster_open_monitoring_prometheus_node_exporter.dart';

class const ClusterOpenMonitoringPrometheus({
  /// Configuration block for JMX Exporter. See `jmxExporter` Block below.
  final pulumi.Input<ClusterOpenMonitoringPrometheusJmxExporter?>? jmxExporter,

  /// Configuration block for Node Exporter. See `nodeExporter` Block below.
  final pulumi.Input<ClusterOpenMonitoringPrometheusNodeExporter?>?
  nodeExporter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jmxExporter':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterOpenMonitoringPrometheusJmxExporter,
            Map<String, dynamic>
          >(jmxExporter, (value) => value.toMap()),
      'nodeExporter':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterOpenMonitoringPrometheusNodeExporter,
            Map<String, dynamic>
          >(nodeExporter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jmxExporter: pulumi.decodeOptionalObjectInput(
        map['jmxExporter'],
        ClusterOpenMonitoringPrometheusJmxExporter.fromMap,
      ),
      nodeExporter: pulumi.decodeOptionalObjectInput(
        map['nodeExporter'],
        ClusterOpenMonitoringPrometheusNodeExporter.fromMap,
      ),
    );
  }
}
