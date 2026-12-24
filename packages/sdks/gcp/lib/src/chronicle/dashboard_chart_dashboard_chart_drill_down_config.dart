// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_chart_dashboard_chart_drill_down_config_left_drill_down.dart';
import 'dashboard_chart_dashboard_chart_drill_down_config_right_drill_down.dart';

class const DashboardChartDashboardChartDrillDownConfig({
  /// Structure is documented below.
  final pulumi.Input<
    List<DashboardChartDashboardChartDrillDownConfigLeftDrillDown>?
  >?
  leftDrillDowns,

  /// Structure is documented below.
  final pulumi.Input<
    List<DashboardChartDashboardChartDrillDownConfigRightDrillDown>?
  >?
  rightDrillDowns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'leftDrillDowns':
          ?pulumi.Input.mapOptionalInputValue<
            List<DashboardChartDashboardChartDrillDownConfigLeftDrillDown>,
            List<Map<String, dynamic>>
          >(
            leftDrillDowns,
            (value) =>
                pulumi.Input.encodeList<
                  DashboardChartDashboardChartDrillDownConfigLeftDrillDown,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rightDrillDowns':
          ?pulumi.Input.mapOptionalInputValue<
            List<DashboardChartDashboardChartDrillDownConfigRightDrillDown>,
            List<Map<String, dynamic>>
          >(
            rightDrillDowns,
            (value) =>
                pulumi.Input.encodeList<
                  DashboardChartDashboardChartDrillDownConfigRightDrillDown,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      leftDrillDowns: pulumi.decodeOptionalInput(
        map['leftDrillDowns'],
        (value) => pulumi.decodeObjectList(
          value,
          DashboardChartDashboardChartDrillDownConfigLeftDrillDown.fromMap,
        ),
      ),
      rightDrillDowns: pulumi.decodeOptionalInput(
        map['rightDrillDowns'],
        (value) => pulumi.decodeObjectList(
          value,
          DashboardChartDashboardChartDrillDownConfigRightDrillDown.fromMap,
        ),
      ),
    );
  }
}
