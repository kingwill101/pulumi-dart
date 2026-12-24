import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Indicates the visualization type for the PieChart.
enum PieChartChartType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pieChartTypeUnspecified("PIE_CHART_TYPE_UNSPECIFIED"),
  pie("PIE"),
  donut("DONUT");

  static PieChartChartType fromValue(String value) => switch (value) {
    "PIE_CHART_TYPE_UNSPECIFIED" => .pieChartTypeUnspecified,
    "PIE" => .pie,
    "DONUT" => .donut,
    _ => throw ArgumentError('Unknown PieChartChartType value: $value'),
  };
}
