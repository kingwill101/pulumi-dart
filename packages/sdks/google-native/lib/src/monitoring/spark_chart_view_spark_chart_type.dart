import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The type of sparkchart to show in this chartView.
enum SparkChartViewSparkChartType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sparkChartTypeUnspecified("SPARK_CHART_TYPE_UNSPECIFIED"),
  sparkLine("SPARK_LINE"),
  sparkBar("SPARK_BAR");

  static SparkChartViewSparkChartType fromValue(String value) =>
      switch (value) {
        "SPARK_CHART_TYPE_UNSPECIFIED" => .sparkChartTypeUnspecified,
        "SPARK_LINE" => .sparkLine,
        "SPARK_BAR" => .sparkBar,
        _ => throw ArgumentError(
          'Unknown SparkChartViewSparkChartType value: $value',
        ),
      };
}
