import 'package:pulumi/pulumi.dart' as pulumi;

/// Kind of the signal definition
enum SignalKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azureResourceMetric("AzureResourceMetric"),
  logAnalyticsQuery("LogAnalyticsQuery"),
  prometheusMetricsQuery("PrometheusMetricsQuery");

  static SignalKind fromValue(String value) => switch (value) {
    "AzureResourceMetric" => .azureResourceMetric,
    "LogAnalyticsQuery" => .logAnalyticsQuery,
    "PrometheusMetricsQuery" => .prometheusMetricsQuery,
    _ => throw ArgumentError('Unknown SignalKind value: $value'),
  };
}
