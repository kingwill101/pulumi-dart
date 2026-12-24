// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_chart_dashboard_chart_visualization_google_maps_config_data_settings.dart';
import 'dashboard_chart_dashboard_chart_visualization_google_maps_config_map_position.dart';
import 'dashboard_chart_dashboard_chart_visualization_google_maps_config_point_settings.dart';

class const DashboardChartDashboardChartVisualizationGoogleMapsConfig({
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    DashboardChartDashboardChartVisualizationGoogleMapsConfigDataSettings?
  >?
  dataSettings,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    DashboardChartDashboardChartVisualizationGoogleMapsConfigMapPosition?
  >?
  mapPosition,

  /// Possible values are: `PLOT_MODE_UNSPECIFIED`, `PLOT_MODE_POINTS`, `PLOT_MODE_HEATMAP`, `PLOT_MODE_BOTH`.
  final pulumi.Input<String?>? plotMode,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    DashboardChartDashboardChartVisualizationGoogleMapsConfigPointSettings?
  >?
  pointSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartVisualizationGoogleMapsConfigDataSettings,
            Map<String, dynamic>
          >(dataSettings, (value) => value.toMap()),
      'mapPosition':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartVisualizationGoogleMapsConfigMapPosition,
            Map<String, dynamic>
          >(mapPosition, (value) => value.toMap()),
      'plotMode': ?plotMode,
      'pointSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartVisualizationGoogleMapsConfigPointSettings,
            Map<String, dynamic>
          >(pointSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSettings: pulumi.decodeOptionalObjectInput(
        map['dataSettings'],
        DashboardChartDashboardChartVisualizationGoogleMapsConfigDataSettings
            .fromMap,
      ),
      mapPosition: pulumi.decodeOptionalObjectInput(
        map['mapPosition'],
        DashboardChartDashboardChartVisualizationGoogleMapsConfigMapPosition
            .fromMap,
      ),
      plotMode: pulumi.decodeOptionalInput(
        map['plotMode'],
        pulumi.decodeString,
      ),
      pointSettings: pulumi.decodeOptionalObjectInput(
        map['pointSettings'],
        DashboardChartDashboardChartVisualizationGoogleMapsConfigPointSettings
            .fromMap,
      ),
    );
  }
}
