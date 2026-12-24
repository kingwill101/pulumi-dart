// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_open_monitoring_prometheus.dart';

class const ClusterOpenMonitoring({
  /// Configuration block for Prometheus settings for open monitoring. See `prometheus` Block below.
  required final pulumi.Input<ClusterOpenMonitoringPrometheus> prometheus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'prometheus':
          pulumi.Input.mapInputValue<
            ClusterOpenMonitoringPrometheus,
            Map<String, dynamic>
          >(prometheus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prometheus: pulumi.decodeObjectInput(
        map['prometheus'],
        ClusterOpenMonitoringPrometheus.fromMap,
      ),
    );
  }
}
