// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_chart_dashboard_chart_visualization_table_config_column_render_type_setting.dart';
import 'dashboard_chart_dashboard_chart_visualization_table_config_column_tooltip_setting.dart';

class const DashboardChartDashboardChartVisualizationTableConfig({
  /// Structure is documented below.
  final pulumi.Input<
    List<
      DashboardChartDashboardChartVisualizationTableConfigColumnRenderTypeSetting
    >?
  >?
  columnRenderTypeSettings,

  /// Structure is documented below.
  final pulumi.Input<
    List<
      DashboardChartDashboardChartVisualizationTableConfigColumnTooltipSetting
    >?
  >?
  columnTooltipSettings,

  /// (Optional)
  final pulumi.Input<bool?>? enableTextWrap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnRenderTypeSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DashboardChartDashboardChartVisualizationTableConfigColumnRenderTypeSetting
            >,
            List<Map<String, dynamic>>
          >(
            columnRenderTypeSettings,
            (value) =>
                pulumi.Input.encodeList<
                  DashboardChartDashboardChartVisualizationTableConfigColumnRenderTypeSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'columnTooltipSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DashboardChartDashboardChartVisualizationTableConfigColumnTooltipSetting
            >,
            List<Map<String, dynamic>>
          >(
            columnTooltipSettings,
            (value) =>
                pulumi.Input.encodeList<
                  DashboardChartDashboardChartVisualizationTableConfigColumnTooltipSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableTextWrap': ?enableTextWrap,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnRenderTypeSettings: pulumi.decodeOptionalInput(
        map['columnRenderTypeSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          DashboardChartDashboardChartVisualizationTableConfigColumnRenderTypeSetting
              .fromMap,
        ),
      ),
      columnTooltipSettings: pulumi.decodeOptionalInput(
        map['columnTooltipSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          DashboardChartDashboardChartVisualizationTableConfigColumnTooltipSetting
              .fromMap,
        ),
      ),
      enableTextWrap: pulumi.decodeOptionalInput(
        map['enableTextWrap'],
        pulumi.decodeBool,
      ),
    );
  }
}
