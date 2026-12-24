// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_chart_dashboard_chart_drill_down_config_left_drill_down_custom_settings.dart';
import 'dashboard_chart_dashboard_chart_drill_down_config_left_drill_down_default_settings.dart';

class const DashboardChartDashboardChartDrillDownConfigLeftDrillDown({
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    DashboardChartDashboardChartDrillDownConfigLeftDrillDownCustomSettings?
  >?
  customSettings,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    DashboardChartDashboardChartDrillDownConfigLeftDrillDownDefaultSettings?
  >?
  defaultSettings,

  /// (Required)
  required final pulumi.Input<String> displayName,

  /// (Required)
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartDrillDownConfigLeftDrillDownCustomSettings,
            Map<String, dynamic>
          >(customSettings, (value) => value.toMap()),
      'defaultSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartDrillDownConfigLeftDrillDownDefaultSettings,
            Map<String, dynamic>
          >(defaultSettings, (value) => value.toMap()),
      'displayName': displayName,
      'id': id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customSettings: pulumi.decodeOptionalObjectInput(
        map['customSettings'],
        DashboardChartDashboardChartDrillDownConfigLeftDrillDownCustomSettings
            .fromMap,
      ),
      defaultSettings: pulumi.decodeOptionalObjectInput(
        map['defaultSettings'],
        DashboardChartDashboardChartDrillDownConfigLeftDrillDownDefaultSettings
            .fromMap,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
