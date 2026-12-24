import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Store rendering strategy
enum TimeSeriesTableMetricVisualization(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  metricVisualizationUnspecified("METRIC_VISUALIZATION_UNSPECIFIED"),
  number("NUMBER"),
  bar("BAR");

  static TimeSeriesTableMetricVisualization fromValue(String value) =>
      switch (value) {
        "METRIC_VISUALIZATION_UNSPECIFIED" => .metricVisualizationUnspecified,
        "NUMBER" => .number,
        "BAR" => .bar,
        _ => throw ArgumentError(
          'Unknown TimeSeriesTableMetricVisualization value: $value',
        ),
      };
}
