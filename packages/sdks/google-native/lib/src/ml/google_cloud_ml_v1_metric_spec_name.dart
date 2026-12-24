import 'package:pulumi/pulumi.dart' as pulumi;

/// metric name.
enum GoogleCloudMlV1MetricSpecName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  metricNameUnspecified("METRIC_NAME_UNSPECIFIED"),
  cpuUsage("CPU_USAGE"),
  gpuDutyCycle("GPU_DUTY_CYCLE");

  static GoogleCloudMlV1MetricSpecName fromValue(String value) =>
      switch (value) {
        "METRIC_NAME_UNSPECIFIED" => .metricNameUnspecified,
        "CPU_USAGE" => .cpuUsage,
        "GPU_DUTY_CYCLE" => .gpuDutyCycle,
        _ => throw ArgumentError(
          'Unknown GoogleCloudMlV1MetricSpecName value: $value',
        ),
      };
}
