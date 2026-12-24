import 'package:pulumi/pulumi.dart' as pulumi;

enum BasicPerfSampleSeriesPerfMetricType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  perfMetricTypeUnspecified("perfMetricTypeUnspecified"),
  memory("memory"),
  cpu("cpu"),
  network("network"),
  graphics("graphics");

  static BasicPerfSampleSeriesPerfMetricType fromValue(String value) =>
      switch (value) {
        "perfMetricTypeUnspecified" => .perfMetricTypeUnspecified,
        "memory" => .memory,
        "cpu" => .cpu,
        "network" => .network,
        "graphics" => .graphics,
        _ => throw ArgumentError(
          'Unknown BasicPerfSampleSeriesPerfMetricType value: $value',
        ),
      };
}
