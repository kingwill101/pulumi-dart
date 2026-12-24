import 'package:pulumi/pulumi.dart' as pulumi;

enum EnterpriseCrmEventbusProtoTaskAlertConfigMetricType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  metricTypeUnspecified("METRIC_TYPE_UNSPECIFIED"),
  taskErrorRate("TASK_ERROR_RATE"),
  taskWarningRate("TASK_WARNING_RATE"),
  taskRate("TASK_RATE"),
  taskAverageDuration("TASK_AVERAGE_DURATION"),
  taskPercentileDuration("TASK_PERCENTILE_DURATION");

  static EnterpriseCrmEventbusProtoTaskAlertConfigMetricType fromValue(
    String value,
  ) => switch (value) {
    "METRIC_TYPE_UNSPECIFIED" => .metricTypeUnspecified,
    "TASK_ERROR_RATE" => .taskErrorRate,
    "TASK_WARNING_RATE" => .taskWarningRate,
    "TASK_RATE" => .taskRate,
    "TASK_AVERAGE_DURATION" => .taskAverageDuration,
    "TASK_PERCENTILE_DURATION" => .taskPercentileDuration,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmEventbusProtoTaskAlertConfigMetricType value: $value',
    ),
  };
}
