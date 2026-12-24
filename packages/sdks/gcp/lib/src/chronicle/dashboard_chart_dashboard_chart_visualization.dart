// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_chart_dashboard_chart_visualization_button.dart';
import 'dashboard_chart_dashboard_chart_visualization_column_def.dart';
import 'dashboard_chart_dashboard_chart_visualization_google_maps_config.dart';
import 'dashboard_chart_dashboard_chart_visualization_legend.dart';
import 'dashboard_chart_dashboard_chart_visualization_markdown.dart';
import 'dashboard_chart_dashboard_chart_visualization_series.dart';
import 'dashboard_chart_dashboard_chart_visualization_table_config.dart';
import 'dashboard_chart_dashboard_chart_visualization_tooltip.dart';
import 'dashboard_chart_dashboard_chart_visualization_visual_map.dart';
import 'dashboard_chart_dashboard_chart_visualization_xaxis.dart';
import 'dashboard_chart_dashboard_chart_visualization_yaxis.dart';

class const DashboardChartDashboardChartVisualization({
  /// Button config if tileType is TILE_TYPE_BUTTON.
  /// Structure is documented below.
  final pulumi.Input<DashboardChartDashboardChartVisualizationButton?>? button,

  /// Structure is documented below.
  final pulumi.Input<List<DashboardChartDashboardChartVisualizationColumnDef>?>?
  columnDefs,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    DashboardChartDashboardChartVisualizationGoogleMapsConfig?
  >?
  googleMapsConfig,

  /// (Optional)
  final pulumi.Input<String?>? groupingType,

  /// Structure is documented below.
  final pulumi.Input<List<DashboardChartDashboardChartVisualizationLegend>?>?
  legends,

  /// Markdown config if tileType is TILE_TYPE_MARKDOWN.
  /// Structure is documented below.
  final pulumi.Input<DashboardChartDashboardChartVisualizationMarkdown?>?
  markdown,

  /// Structure is documented below.
  final pulumi.Input<List<DashboardChartDashboardChartVisualizationSeries>?>?
  series,

  /// (Optional)
  final pulumi.Input<List<String>?>? seriesColumns,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<DashboardChartDashboardChartVisualizationTableConfig?>?
  tableConfig,

  /// (Optional)
  final pulumi.Input<bool?>? thresholdColoringEnabled,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<DashboardChartDashboardChartVisualizationTooltip?>?
  tooltip,

  /// Structure is documented below.
  final pulumi.Input<List<DashboardChartDashboardChartVisualizationVisualMap>?>?
  visualMaps,

  /// Structure is documented below.
  final pulumi.Input<List<DashboardChartDashboardChartVisualizationXAxis>?>?
  xAxes,

  /// Structure is documented below.
  final pulumi.Input<List<DashboardChartDashboardChartVisualizationYAxis>?>?
  yAxes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'button':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartVisualizationButton,
            Map<String, dynamic>
          >(button, (value) => value.toMap()),
      'columnDefs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DashboardChartDashboardChartVisualizationColumnDef>,
            List<Map<String, dynamic>>
          >(
            columnDefs,
            (value) =>
                pulumi.Input.encodeList<
                  DashboardChartDashboardChartVisualizationColumnDef,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'googleMapsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartVisualizationGoogleMapsConfig,
            Map<String, dynamic>
          >(googleMapsConfig, (value) => value.toMap()),
      'groupingType': ?groupingType,
      'legends':
          ?pulumi.Input.mapOptionalInputValue<
            List<DashboardChartDashboardChartVisualizationLegend>,
            List<Map<String, dynamic>>
          >(
            legends,
            (value) =>
                pulumi.Input.encodeList<
                  DashboardChartDashboardChartVisualizationLegend,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'markdown':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartVisualizationMarkdown,
            Map<String, dynamic>
          >(markdown, (value) => value.toMap()),
      'series':
          ?pulumi.Input.mapOptionalInputValue<
            List<DashboardChartDashboardChartVisualizationSeries>,
            List<Map<String, dynamic>>
          >(
            series,
            (value) =>
                pulumi.Input.encodeList<
                  DashboardChartDashboardChartVisualizationSeries,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'seriesColumns': ?seriesColumns,
      'tableConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartVisualizationTableConfig,
            Map<String, dynamic>
          >(tableConfig, (value) => value.toMap()),
      'thresholdColoringEnabled': ?thresholdColoringEnabled,
      'tooltip':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartVisualizationTooltip,
            Map<String, dynamic>
          >(tooltip, (value) => value.toMap()),
      'visualMaps':
          ?pulumi.Input.mapOptionalInputValue<
            List<DashboardChartDashboardChartVisualizationVisualMap>,
            List<Map<String, dynamic>>
          >(
            visualMaps,
            (value) =>
                pulumi.Input.encodeList<
                  DashboardChartDashboardChartVisualizationVisualMap,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'xAxes':
          ?pulumi.Input.mapOptionalInputValue<
            List<DashboardChartDashboardChartVisualizationXAxis>,
            List<Map<String, dynamic>>
          >(
            xAxes,
            (value) =>
                pulumi.Input.encodeList<
                  DashboardChartDashboardChartVisualizationXAxis,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'yAxes':
          ?pulumi.Input.mapOptionalInputValue<
            List<DashboardChartDashboardChartVisualizationYAxis>,
            List<Map<String, dynamic>>
          >(
            yAxes,
            (value) =>
                pulumi.Input.encodeList<
                  DashboardChartDashboardChartVisualizationYAxis,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      button: pulumi.decodeOptionalObjectInput(
        map['button'],
        DashboardChartDashboardChartVisualizationButton.fromMap,
      ),
      columnDefs: pulumi.decodeOptionalInput(
        map['columnDefs'],
        (value) => pulumi.decodeObjectList(
          value,
          DashboardChartDashboardChartVisualizationColumnDef.fromMap,
        ),
      ),
      googleMapsConfig: pulumi.decodeOptionalObjectInput(
        map['googleMapsConfig'],
        DashboardChartDashboardChartVisualizationGoogleMapsConfig.fromMap,
      ),
      groupingType: pulumi.decodeOptionalInput(
        map['groupingType'],
        pulumi.decodeString,
      ),
      legends: pulumi.decodeOptionalInput(
        map['legends'],
        (value) => pulumi.decodeObjectList(
          value,
          DashboardChartDashboardChartVisualizationLegend.fromMap,
        ),
      ),
      markdown: pulumi.decodeOptionalObjectInput(
        map['markdown'],
        DashboardChartDashboardChartVisualizationMarkdown.fromMap,
      ),
      series: pulumi.decodeOptionalInput(
        map['series'],
        (value) => pulumi.decodeObjectList(
          value,
          DashboardChartDashboardChartVisualizationSeries.fromMap,
        ),
      ),
      seriesColumns: pulumi.decodeOptionalInput(
        map['seriesColumns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tableConfig: pulumi.decodeOptionalObjectInput(
        map['tableConfig'],
        DashboardChartDashboardChartVisualizationTableConfig.fromMap,
      ),
      thresholdColoringEnabled: pulumi.decodeOptionalInput(
        map['thresholdColoringEnabled'],
        pulumi.decodeBool,
      ),
      tooltip: pulumi.decodeOptionalObjectInput(
        map['tooltip'],
        DashboardChartDashboardChartVisualizationTooltip.fromMap,
      ),
      visualMaps: pulumi.decodeOptionalInput(
        map['visualMaps'],
        (value) => pulumi.decodeObjectList(
          value,
          DashboardChartDashboardChartVisualizationVisualMap.fromMap,
        ),
      ),
      xAxes: pulumi.decodeOptionalInput(
        map['xAxes'],
        (value) => pulumi.decodeObjectList(
          value,
          DashboardChartDashboardChartVisualizationXAxis.fromMap,
        ),
      ),
      yAxes: pulumi.decodeOptionalInput(
        map['yAxes'],
        (value) => pulumi.decodeObjectList(
          value,
          DashboardChartDashboardChartVisualizationYAxis.fromMap,
        ),
      ),
    );
  }
}
