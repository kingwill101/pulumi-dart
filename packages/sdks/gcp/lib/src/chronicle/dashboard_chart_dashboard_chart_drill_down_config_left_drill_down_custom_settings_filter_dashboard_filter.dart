// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_chart_dashboard_chart_drill_down_config_left_drill_down_custom_settings_filter_dashboard_filter_filter_operator_and_value.dart';

class const DashboardChartDashboardChartDrillDownConfigLeftDrillDownCustomSettingsFilterDashboardFilter({
  /// (Required)
  required final pulumi.Input<String> dashboardFilterId,

  /// Structure is documented below.
  required final pulumi.Input<
    List<
      DashboardChartDashboardChartDrillDownConfigLeftDrillDownCustomSettingsFilterDashboardFilterFilterOperatorAndValue
    >
  >
  filterOperatorAndValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dashboardFilterId': dashboardFilterId,
      'filterOperatorAndValues':
          pulumi.Input.mapInputValue<
            List<
              DashboardChartDashboardChartDrillDownConfigLeftDrillDownCustomSettingsFilterDashboardFilterFilterOperatorAndValue
            >,
            List<Map<String, dynamic>>
          >(
            filterOperatorAndValues,
            (value) =>
                pulumi.Input.encodeList<
                  DashboardChartDashboardChartDrillDownConfigLeftDrillDownCustomSettingsFilterDashboardFilterFilterOperatorAndValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dashboardFilterId: pulumi.decodeInput(
        map['dashboardFilterId'],
        pulumi.decodeString,
      ),
      filterOperatorAndValues: pulumi.decodeInput(
        map['filterOperatorAndValues'],
        (value) => pulumi.decodeObjectList(
          value,
          DashboardChartDashboardChartDrillDownConfigLeftDrillDownCustomSettingsFilterDashboardFilterFilterOperatorAndValue
              .fromMap,
        ),
      ),
    );
  }
}
