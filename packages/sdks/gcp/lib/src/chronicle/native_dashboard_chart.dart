// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'native_dashboard_chart_chart_layout.dart';

class const NativeDashboardChart({
  /// The visual layout parameters of this chart within the dashboard.
  /// Structure is documented below.
  final pulumi.Input<NativeDashboardChartChartLayout?>? chartLayout,

  /// The resource name of the associated DashboardChart.
  final pulumi.Input<String?>? dashboardChart,

  /// List of dashboard filter IDs applied to this chart.
  final pulumi.Input<List<String>?>? filtersIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chartLayout':
          ?pulumi.Input.mapOptionalInputValue<
            NativeDashboardChartChartLayout,
            Map<String, dynamic>
          >(chartLayout, (value) => value.toMap()),
      'dashboardChart': ?dashboardChart,
      'filtersIds': ?filtersIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chartLayout: pulumi.decodeOptionalObjectInput(
        map['chartLayout'],
        NativeDashboardChartChartLayout.fromMap,
      ),
      dashboardChart: pulumi.decodeOptionalInput(
        map['dashboardChart'],
        pulumi.decodeString,
      ),
      filtersIds: pulumi.decodeOptionalInput(
        map['filtersIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
