// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_chart_dashboard_chart_visualization_visual_map_piece.dart';

class const DashboardChartDashboardChartVisualizationVisualMap({
  /// Structure is documented below.
  final pulumi.Input<
    List<DashboardChartDashboardChartVisualizationVisualMapPiece>?
  >?
  pieces,

  /// Possible values are: `VISUAL_MAP_TYPE_UNSPECIFIED`, `CONTINUOUS`, `PIECEWISE`.
  final pulumi.Input<String?>? visualMapType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pieces':
          ?pulumi.Input.mapOptionalInputValue<
            List<DashboardChartDashboardChartVisualizationVisualMapPiece>,
            List<Map<String, dynamic>>
          >(
            pieces,
            (value) =>
                pulumi.Input.encodeList<
                  DashboardChartDashboardChartVisualizationVisualMapPiece,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'visualMapType': ?visualMapType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pieces: pulumi.decodeOptionalInput(
        map['pieces'],
        (value) => pulumi.decodeObjectList(
          value,
          DashboardChartDashboardChartVisualizationVisualMapPiece.fromMap,
        ),
      ),
      visualMapType: pulumi.decodeOptionalInput(
        map['visualMapType'],
        pulumi.decodeString,
      ),
    );
  }
}
