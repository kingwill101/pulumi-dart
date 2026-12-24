// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_chart_dashboard_chart_drill_down_config_left_drill_down_custom_settings_external_link.dart';
import 'dashboard_chart_dashboard_chart_drill_down_config_left_drill_down_custom_settings_filter.dart';
import 'dashboard_chart_dashboard_chart_drill_down_config_left_drill_down_custom_settings_query.dart';

class const DashboardChartDashboardChartDrillDownConfigLeftDrillDownCustomSettings({
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    DashboardChartDashboardChartDrillDownConfigLeftDrillDownCustomSettingsExternalLink?
  >?
  externalLink,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    DashboardChartDashboardChartDrillDownConfigLeftDrillDownCustomSettingsFilter?
  >?
  filter,

  /// (Optional)
  final pulumi.Input<String?>? leftClickColumn,

  /// (Required)
  required final pulumi.Input<bool> newTab,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    DashboardChartDashboardChartDrillDownConfigLeftDrillDownCustomSettingsQuery?
  >?
  query,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalLink':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartDrillDownConfigLeftDrillDownCustomSettingsExternalLink,
            Map<String, dynamic>
          >(externalLink, (value) => value.toMap()),
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartDrillDownConfigLeftDrillDownCustomSettingsFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'leftClickColumn': ?leftClickColumn,
      'newTab': newTab,
      'query':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartDrillDownConfigLeftDrillDownCustomSettingsQuery,
            Map<String, dynamic>
          >(query, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalLink: pulumi.decodeOptionalObjectInput(
        map['externalLink'],
        DashboardChartDashboardChartDrillDownConfigLeftDrillDownCustomSettingsExternalLink
            .fromMap,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        DashboardChartDashboardChartDrillDownConfigLeftDrillDownCustomSettingsFilter
            .fromMap,
      ),
      leftClickColumn: pulumi.decodeOptionalInput(
        map['leftClickColumn'],
        pulumi.decodeString,
      ),
      newTab: pulumi.decodeInput(map['newTab'], pulumi.decodeBool),
      query: pulumi.decodeOptionalObjectInput(
        map['query'],
        DashboardChartDashboardChartDrillDownConfigLeftDrillDownCustomSettingsQuery
            .fromMap,
      ),
    );
  }
}
