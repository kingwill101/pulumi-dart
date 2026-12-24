// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_chart_dashboard_chart_visualization_series_item_colors_color_value.dart';

class const DashboardChartDashboardChartVisualizationSeriesItemColorsColor({
  /// (Optional)
  final pulumi.Input<String?>? key,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    DashboardChartDashboardChartVisualizationSeriesItemColorsColorValue?
  >?
  value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': ?key,
      'value':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartVisualizationSeriesItemColorsColorValue,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeOptionalObjectInput(
        map['value'],
        DashboardChartDashboardChartVisualizationSeriesItemColorsColorValue
            .fromMap,
      ),
    );
  }
}
