// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_chart_dashboard_chart_drill_down_config_right_drill_down_custom_settings_external_link.dart';
import 'dashboard_chart_dashboard_chart_drill_down_config_right_drill_down_custom_settings_filter.dart';
import 'dashboard_chart_dashboard_chart_drill_down_config_right_drill_down_custom_settings_query.dart';

class const DashboardChartDashboardChartDrillDownConfigRightDrillDownCustomSettings({
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    DashboardChartDashboardChartDrillDownConfigRightDrillDownCustomSettingsExternalLink?
  >?
  externalLink,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    DashboardChartDashboardChartDrillDownConfigRightDrillDownCustomSettingsFilter?
  >?
  filter,

  /// (Required)
  required final pulumi.Input<bool> newTab,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    DashboardChartDashboardChartDrillDownConfigRightDrillDownCustomSettingsQuery?
  >?
  query,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalLink':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartDrillDownConfigRightDrillDownCustomSettingsExternalLink,
            Map<String, dynamic>
          >(externalLink, (value) => value.toMap()),
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartDrillDownConfigRightDrillDownCustomSettingsFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'newTab': newTab,
      'query':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartDrillDownConfigRightDrillDownCustomSettingsQuery,
            Map<String, dynamic>
          >(query, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalLink: pulumi.decodeOptionalObjectInput(
        map['externalLink'],
        DashboardChartDashboardChartDrillDownConfigRightDrillDownCustomSettingsExternalLink
            .fromMap,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        DashboardChartDashboardChartDrillDownConfigRightDrillDownCustomSettingsFilter
            .fromMap,
      ),
      newTab: pulumi.decodeInput(map['newTab'], pulumi.decodeBool),
      query: pulumi.decodeOptionalObjectInput(
        map['query'],
        DashboardChartDashboardChartDrillDownConfigRightDrillDownCustomSettingsQuery
            .fromMap,
      ),
    );
  }
}
