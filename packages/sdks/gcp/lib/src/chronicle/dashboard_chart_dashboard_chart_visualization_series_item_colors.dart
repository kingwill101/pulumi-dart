// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_chart_dashboard_chart_visualization_series_item_colors_color.dart';

class const DashboardChartDashboardChartVisualizationSeriesItemColors({
  /// Structure is documented below.
  final pulumi.Input<
    List<DashboardChartDashboardChartVisualizationSeriesItemColorsColor>?
  >?
  colors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'colors':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DashboardChartDashboardChartVisualizationSeriesItemColorsColor
            >,
            List<Map<String, dynamic>>
          >(
            colors,
            (value) =>
                pulumi.Input.encodeList<
                  DashboardChartDashboardChartVisualizationSeriesItemColorsColor,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      colors: pulumi.decodeOptionalInput(
        map['colors'],
        (value) => pulumi.decodeObjectList(
          value,
          DashboardChartDashboardChartVisualizationSeriesItemColorsColor
              .fromMap,
        ),
      ),
    );
  }
}
