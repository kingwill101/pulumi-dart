// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_cluster_config_dataproc_metric_config_metric.dart';

class const ClusterClusterConfigDataprocMetricConfig({
  /// Metrics sources to enable.
  required final pulumi.Input<
    List<ClusterClusterConfigDataprocMetricConfigMetric>
  >
  metrics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metrics':
          pulumi.Input.mapInputValue<
            List<ClusterClusterConfigDataprocMetricConfigMetric>,
            List<Map<String, dynamic>>
          >(
            metrics,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterClusterConfigDataprocMetricConfigMetric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metrics: pulumi.decodeInput(
        map['metrics'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterClusterConfigDataprocMetricConfigMetric.fromMap,
        ),
      ),
    );
  }
}
