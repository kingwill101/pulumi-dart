// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_chart_dashboard_chart_chart_datasource.dart';
import 'dashboard_chart_dashboard_chart_drill_down_config.dart';
import 'dashboard_chart_dashboard_chart_visualization.dart';

class const DashboardChartDashboardChart({
  /// Query and datasource used in the chart.
  /// Structure is documented below.
  final pulumi.Input<DashboardChartDashboardChartChartDatasource?>?
  chartDatasource,

  /// Description of the dashboardChart.
  final pulumi.Input<String?>? description,

  /// Display name/Title of the dashboardChart visible to users.
  required final pulumi.Input<String> displayName,

  /// Drill down configuration.
  /// Structure is documented below.
  final pulumi.Input<DashboardChartDashboardChartDrillDownConfig?>?
  drillDownConfig,

  /// (Output)
  /// This checksum is computed by the server.
  final pulumi.Input<String?>? etag,

  /// (Output)
  /// The resource name of the DashboardChart.
  final pulumi.Input<String?>? name,

  /// Type of tile (e.g., visualization, button, markdown).
  /// Possible values are: `TILE_TYPE_UNSPECIFIED`, `TILE_TYPE_VISUALIZATION`, `TILE_TYPE_BUTTON`, `TILE_TYPE_MARKDOWN`.
  final pulumi.Input<String?>? tileType,

  /// Visualization config for a chart.
  /// Structure is documented below.
  required final pulumi.Input<DashboardChartDashboardChartVisualization>
  visualization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chartDatasource':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartChartDatasource,
            Map<String, dynamic>
          >(chartDatasource, (value) => value.toMap()),
      'description': ?description,
      'displayName': displayName,
      'drillDownConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartDrillDownConfig,
            Map<String, dynamic>
          >(drillDownConfig, (value) => value.toMap()),
      'etag': ?etag,
      'name': ?name,
      'tileType': ?tileType,
      'visualization':
          pulumi.Input.mapInputValue<
            DashboardChartDashboardChartVisualization,
            Map<String, dynamic>
          >(visualization, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chartDatasource: pulumi.decodeOptionalObjectInput(
        map['chartDatasource'],
        DashboardChartDashboardChartChartDatasource.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      drillDownConfig: pulumi.decodeOptionalObjectInput(
        map['drillDownConfig'],
        DashboardChartDashboardChartDrillDownConfig.fromMap,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tileType: pulumi.decodeOptionalInput(
        map['tileType'],
        pulumi.decodeString,
      ),
      visualization: pulumi.decodeObjectInput(
        map['visualization'],
        DashboardChartDashboardChartVisualization.fromMap,
      ),
    );
  }
}
