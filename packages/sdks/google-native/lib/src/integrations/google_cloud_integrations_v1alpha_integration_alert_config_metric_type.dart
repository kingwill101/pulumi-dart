import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of metric.
enum GoogleCloudIntegrationsV1alphaIntegrationAlertConfigMetricType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  metricTypeUnspecified("METRIC_TYPE_UNSPECIFIED"),
  eventErrorRate("EVENT_ERROR_RATE"),
  eventWarningRate("EVENT_WARNING_RATE"),
  taskErrorRate("TASK_ERROR_RATE"),
  taskWarningRate("TASK_WARNING_RATE"),
  taskRate("TASK_RATE"),
  eventRate("EVENT_RATE"),
  eventAverageDuration("EVENT_AVERAGE_DURATION"),
  eventPercentileDuration("EVENT_PERCENTILE_DURATION"),
  taskAverageDuration("TASK_AVERAGE_DURATION"),
  taskPercentileDuration("TASK_PERCENTILE_DURATION");

  static GoogleCloudIntegrationsV1alphaIntegrationAlertConfigMetricType
  fromValue(String value) => switch (value) {
    "METRIC_TYPE_UNSPECIFIED" => .metricTypeUnspecified,
    "EVENT_ERROR_RATE" => .eventErrorRate,
    "EVENT_WARNING_RATE" => .eventWarningRate,
    "TASK_ERROR_RATE" => .taskErrorRate,
    "TASK_WARNING_RATE" => .taskWarningRate,
    "TASK_RATE" => .taskRate,
    "EVENT_RATE" => .eventRate,
    "EVENT_AVERAGE_DURATION" => .eventAverageDuration,
    "EVENT_PERCENTILE_DURATION" => .eventPercentileDuration,
    "TASK_AVERAGE_DURATION" => .taskAverageDuration,
    "TASK_PERCENTILE_DURATION" => .taskPercentileDuration,
    _ => throw ArgumentError(
      'Unknown GoogleCloudIntegrationsV1alphaIntegrationAlertConfigMetricType value: $value',
    ),
  };
}
