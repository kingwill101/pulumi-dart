// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pie_chart_data_set_response.dart';

/// A widget that displays timeseries data as a pie or a donut.
class const PieChartResponse({
  /// Indicates the visualization type for the PieChart.
  required final pulumi.Input<String> chartType,

  /// The queries for the chart's data.
  required final pulumi.Input<List<PieChartDataSetResponse>> dataSets,

  /// Optional. Indicates whether or not the pie chart should show slices' labels
  required final pulumi.Input<bool> showLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chartType': chartType,
      'dataSets':
          pulumi.Input.mapInputValue<
            List<PieChartDataSetResponse>,
            List<Map<String, dynamic>>
          >(
            dataSets,
            (value) =>
                pulumi.Input.encodeList<
                  PieChartDataSetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'showLabels': showLabels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chartType: pulumi.decodeInput(map['chartType'], pulumi.decodeString),
      dataSets: pulumi.decodeInput(
        map['dataSets'],
        (value) =>
            pulumi.decodeObjectList(value, PieChartDataSetResponse.fromMap),
      ),
      showLabels: pulumi.decodeInput(map['showLabels'], pulumi.decodeBool),
    );
  }
}
