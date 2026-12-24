import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. A standard set of metrics is collected unless metricOverrides are specified for the metric source (see Custom metrics (https://cloud.google.com/dataproc/docs/guides/dataproc-metrics#custom_metrics) for more information).
enum MetricMetricSource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  metricSourceUnspecified("METRIC_SOURCE_UNSPECIFIED"),
  monitoringAgentDefaults("MONITORING_AGENT_DEFAULTS"),
  hdfs("HDFS"),
  spark("SPARK"),
  yarn("YARN"),
  sparkHistoryServer("SPARK_HISTORY_SERVER"),
  hiveserver2("HIVESERVER2"),
  hivemetastore("HIVEMETASTORE"),
  flink("FLINK");

  static MetricMetricSource fromValue(String value) => switch (value) {
    "METRIC_SOURCE_UNSPECIFIED" => .metricSourceUnspecified,
    "MONITORING_AGENT_DEFAULTS" => .monitoringAgentDefaults,
    "HDFS" => .hdfs,
    "SPARK" => .spark,
    "YARN" => .yarn,
    "SPARK_HISTORY_SERVER" => .sparkHistoryServer,
    "HIVESERVER2" => .hiveserver2,
    "HIVEMETASTORE" => .hivemetastore,
    "FLINK" => .flink,
    _ => throw ArgumentError('Unknown MetricMetricSource value: $value'),
  };
}
