// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceMetricsConfigurationMetricSelection({
  /// Set of metric names to collect for the resource. CloudWatch collects only the metrics listed here. Between 1 and 500 names, each between 1 and 255 characters. For the OpenTelemetry metrics published by ElastiCache, see [OpenTelemetry metrics](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/otel-metrics.html).
  required final pulumi.Input<List<String>> includeMetrics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'includeMetrics': includeMetrics};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeMetrics: pulumi.decodeInput(
        map['includeMetrics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
