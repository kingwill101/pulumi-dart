// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_chart_dashboard_chart_visualization_series_area_style.dart';
import 'dashboard_chart_dashboard_chart_visualization_series_data_label.dart';
import 'dashboard_chart_dashboard_chart_visualization_series_encode.dart';
import 'dashboard_chart_dashboard_chart_visualization_series_gauge_config.dart';
import 'dashboard_chart_dashboard_chart_visualization_series_item_colors.dart';
import 'dashboard_chart_dashboard_chart_visualization_series_item_style.dart';
import 'dashboard_chart_dashboard_chart_visualization_series_metric_trend_config.dart';

class const DashboardChartDashboardChartVisualizationSeries({
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<DashboardChartDashboardChartVisualizationSeriesAreaStyle?>?
  areaStyle,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<DashboardChartDashboardChartVisualizationSeriesDataLabel?>?
  dataLabel,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<DashboardChartDashboardChartVisualizationSeriesEncode?>?
  encode,

  /// (Optional)
  final pulumi.Input<String?>? field,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    DashboardChartDashboardChartVisualizationSeriesGaugeConfig?
  >?
  gaugeConfig,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    DashboardChartDashboardChartVisualizationSeriesItemColors?
  >?
  itemColors,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<DashboardChartDashboardChartVisualizationSeriesItemStyle?>?
  itemStyle,

  /// (Optional)
  final pulumi.Input<String?>? label,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    DashboardChartDashboardChartVisualizationSeriesMetricTrendConfig?
  >?
  metricTrendConfig,

  /// (Optional)
  final pulumi.Input<List<String>?>? radii,

  /// User specified series label.
  final pulumi.Input<String?>? seriesName,

  /// Possible values are: `SAMESIGN`, `ALL`, `POSITIVE`, `NEGATIVE`.
  final pulumi.Input<String?>? seriesStackStrategy,

  /// Possible values are: `LINE`, `BAR`, `PIE`, `TEXT`, `MAP`, `GAUGE`, `SCATTERPLOT`.
  final pulumi.Input<String?>? seriesType,

  /// (Optional)
  final pulumi.Input<String?>? seriesUniqueValue,

  /// (Optional)
  final pulumi.Input<bool?>? showBackground,

  /// (Optional)
  final pulumi.Input<bool?>? showSymbol,

  /// (Optional)
  final pulumi.Input<String?>? stack,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'areaStyle':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartVisualizationSeriesAreaStyle,
            Map<String, dynamic>
          >(areaStyle, (value) => value.toMap()),
      'dataLabel':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartVisualizationSeriesDataLabel,
            Map<String, dynamic>
          >(dataLabel, (value) => value.toMap()),
      'encode':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartVisualizationSeriesEncode,
            Map<String, dynamic>
          >(encode, (value) => value.toMap()),
      'field': ?field,
      'gaugeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartVisualizationSeriesGaugeConfig,
            Map<String, dynamic>
          >(gaugeConfig, (value) => value.toMap()),
      'itemColors':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartVisualizationSeriesItemColors,
            Map<String, dynamic>
          >(itemColors, (value) => value.toMap()),
      'itemStyle':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartVisualizationSeriesItemStyle,
            Map<String, dynamic>
          >(itemStyle, (value) => value.toMap()),
      'label': ?label,
      'metricTrendConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartVisualizationSeriesMetricTrendConfig,
            Map<String, dynamic>
          >(metricTrendConfig, (value) => value.toMap()),
      'radii': ?radii,
      'seriesName': ?seriesName,
      'seriesStackStrategy': ?seriesStackStrategy,
      'seriesType': ?seriesType,
      'seriesUniqueValue': ?seriesUniqueValue,
      'showBackground': ?showBackground,
      'showSymbol': ?showSymbol,
      'stack': ?stack,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      areaStyle: pulumi.decodeOptionalObjectInput(
        map['areaStyle'],
        DashboardChartDashboardChartVisualizationSeriesAreaStyle.fromMap,
      ),
      dataLabel: pulumi.decodeOptionalObjectInput(
        map['dataLabel'],
        DashboardChartDashboardChartVisualizationSeriesDataLabel.fromMap,
      ),
      encode: pulumi.decodeOptionalObjectInput(
        map['encode'],
        DashboardChartDashboardChartVisualizationSeriesEncode.fromMap,
      ),
      field: pulumi.decodeOptionalInput(map['field'], pulumi.decodeString),
      gaugeConfig: pulumi.decodeOptionalObjectInput(
        map['gaugeConfig'],
        DashboardChartDashboardChartVisualizationSeriesGaugeConfig.fromMap,
      ),
      itemColors: pulumi.decodeOptionalObjectInput(
        map['itemColors'],
        DashboardChartDashboardChartVisualizationSeriesItemColors.fromMap,
      ),
      itemStyle: pulumi.decodeOptionalObjectInput(
        map['itemStyle'],
        DashboardChartDashboardChartVisualizationSeriesItemStyle.fromMap,
      ),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      metricTrendConfig: pulumi.decodeOptionalObjectInput(
        map['metricTrendConfig'],
        DashboardChartDashboardChartVisualizationSeriesMetricTrendConfig
            .fromMap,
      ),
      radii: pulumi.decodeOptionalInput(
        map['radii'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      seriesName: pulumi.decodeOptionalInput(
        map['seriesName'],
        pulumi.decodeString,
      ),
      seriesStackStrategy: pulumi.decodeOptionalInput(
        map['seriesStackStrategy'],
        pulumi.decodeString,
      ),
      seriesType: pulumi.decodeOptionalInput(
        map['seriesType'],
        pulumi.decodeString,
      ),
      seriesUniqueValue: pulumi.decodeOptionalInput(
        map['seriesUniqueValue'],
        pulumi.decodeString,
      ),
      showBackground: pulumi.decodeOptionalInput(
        map['showBackground'],
        pulumi.decodeBool,
      ),
      showSymbol: pulumi.decodeOptionalInput(
        map['showSymbol'],
        pulumi.decodeBool,
      ),
      stack: pulumi.decodeOptionalInput(map['stack'], pulumi.decodeString),
    );
  }
}
