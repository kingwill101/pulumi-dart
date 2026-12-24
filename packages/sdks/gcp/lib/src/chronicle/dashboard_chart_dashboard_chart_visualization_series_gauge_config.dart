// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_chart_dashboard_chart_visualization_series_gauge_config_base_value.dart';
import 'dashboard_chart_dashboard_chart_visualization_series_gauge_config_limit_value.dart';
import 'dashboard_chart_dashboard_chart_visualization_series_gauge_config_threshold_value.dart';

class const DashboardChartDashboardChartVisualizationSeriesGaugeConfig({
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    DashboardChartDashboardChartVisualizationSeriesGaugeConfigBaseValue?
  >?
  baseValue,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    DashboardChartDashboardChartVisualizationSeriesGaugeConfigLimitValue?
  >?
  limitValue,

  /// Structure is documented below.
  final pulumi.Input<
    List<
      DashboardChartDashboardChartVisualizationSeriesGaugeConfigThresholdValue
    >?
  >?
  thresholdValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseValue':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartVisualizationSeriesGaugeConfigBaseValue,
            Map<String, dynamic>
          >(baseValue, (value) => value.toMap()),
      'limitValue':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartVisualizationSeriesGaugeConfigLimitValue,
            Map<String, dynamic>
          >(limitValue, (value) => value.toMap()),
      'thresholdValues':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DashboardChartDashboardChartVisualizationSeriesGaugeConfigThresholdValue
            >,
            List<Map<String, dynamic>>
          >(
            thresholdValues,
            (value) =>
                pulumi.Input.encodeList<
                  DashboardChartDashboardChartVisualizationSeriesGaugeConfigThresholdValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseValue: pulumi.decodeOptionalObjectInput(
        map['baseValue'],
        DashboardChartDashboardChartVisualizationSeriesGaugeConfigBaseValue
            .fromMap,
      ),
      limitValue: pulumi.decodeOptionalObjectInput(
        map['limitValue'],
        DashboardChartDashboardChartVisualizationSeriesGaugeConfigLimitValue
            .fromMap,
      ),
      thresholdValues: pulumi.decodeOptionalInput(
        map['thresholdValues'],
        (value) => pulumi.decodeObjectList(
          value,
          DashboardChartDashboardChartVisualizationSeriesGaugeConfigThresholdValue
              .fromMap,
        ),
      ),
    );
  }
}
