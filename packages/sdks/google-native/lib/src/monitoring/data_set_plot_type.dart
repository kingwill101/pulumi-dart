import 'package:pulumi/pulumi.dart' as pulumi;

/// How this data should be plotted on the chart.
enum DataSetPlotType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  plotTypeUnspecified("PLOT_TYPE_UNSPECIFIED"),
  line("LINE"),
  stackedArea("STACKED_AREA"),
  stackedBar("STACKED_BAR"),
  heatmap("HEATMAP");

  static DataSetPlotType fromValue(String value) => switch (value) {
    "PLOT_TYPE_UNSPECIFIED" => .plotTypeUnspecified,
    "LINE" => .line,
    "STACKED_AREA" => .stackedArea,
    "STACKED_BAR" => .stackedBar,
    "HEATMAP" => .heatmap,
    _ => throw ArgumentError('Unknown DataSetPlotType value: $value'),
  };
}
