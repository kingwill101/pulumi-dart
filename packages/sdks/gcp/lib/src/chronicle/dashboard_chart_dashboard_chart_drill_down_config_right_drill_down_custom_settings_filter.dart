// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_chart_dashboard_chart_drill_down_config_right_drill_down_custom_settings_filter_dashboard_filter.dart';

class const DashboardChartDashboardChartDrillDownConfigRightDrillDownCustomSettingsFilter({
  /// Structure is documented below.
  required final pulumi.Input<
    List<
      DashboardChartDashboardChartDrillDownConfigRightDrillDownCustomSettingsFilterDashboardFilter
    >
  >
  dashboardFilters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dashboardFilters':
          pulumi.Input.mapInputValue<
            List<
              DashboardChartDashboardChartDrillDownConfigRightDrillDownCustomSettingsFilterDashboardFilter
            >,
            List<Map<String, dynamic>>
          >(
            dashboardFilters,
            (value) =>
                pulumi.Input.encodeList<
                  DashboardChartDashboardChartDrillDownConfigRightDrillDownCustomSettingsFilterDashboardFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dashboardFilters: pulumi.decodeInput(
        map['dashboardFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          DashboardChartDashboardChartDrillDownConfigRightDrillDownCustomSettingsFilterDashboardFilter
              .fromMap,
        ),
      ),
    );
  }
}
