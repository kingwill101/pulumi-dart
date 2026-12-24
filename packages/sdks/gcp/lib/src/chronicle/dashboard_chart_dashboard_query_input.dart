// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_chart_dashboard_query_input_relative_time.dart';
import 'dashboard_chart_dashboard_query_input_time_window.dart';

class const DashboardChartDashboardQueryInput({
  /// Relative time range.
  /// Structure is documented below.
  final pulumi.Input<DashboardChartDashboardQueryInputRelativeTime?>?
  relativeTime,

  /// Specific start and end times.
  /// Structure is documented below.
  final pulumi.Input<DashboardChartDashboardQueryInputTimeWindow?>? timeWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'relativeTime':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardQueryInputRelativeTime,
            Map<String, dynamic>
          >(relativeTime, (value) => value.toMap()),
      'timeWindow':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardQueryInputTimeWindow,
            Map<String, dynamic>
          >(timeWindow, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      relativeTime: pulumi.decodeOptionalObjectInput(
        map['relativeTime'],
        DashboardChartDashboardQueryInputRelativeTime.fromMap,
      ),
      timeWindow: pulumi.decodeOptionalObjectInput(
        map['timeWindow'],
        DashboardChartDashboardQueryInputTimeWindow.fromMap,
      ),
    );
  }
}
