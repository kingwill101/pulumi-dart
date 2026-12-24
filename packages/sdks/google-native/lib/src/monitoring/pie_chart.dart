// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pie_chart_chart_type.dart';
import 'pie_chart_data_set.dart';

/// A widget that displays timeseries data as a pie or a donut.
class const PieChart({
  /// Indicates the visualization type for the PieChart.
  required final pulumi.Input<PieChartChartType> chartType,

  /// The queries for the chart's data.
  required final pulumi.Input<List<PieChartDataSet>> dataSets,

  /// Optional. Indicates whether or not the pie chart should show slices' labels
  final pulumi.Input<bool?>? showLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chartType': pulumi.Input.mapInputValue<PieChartChartType, String>(
        chartType,
        (value) => value.wireValue,
      ),
      'dataSets':
          pulumi.Input.mapInputValue<
            List<PieChartDataSet>,
            List<Map<String, dynamic>>
          >(
            dataSets,
            (value) =>
                pulumi.Input.encodeList<PieChartDataSet, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'showLabels': ?showLabels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chartType: pulumi.decodeEnumInput(
        map['chartType'],
        PieChartChartType.fromValue,
      ),
      dataSets: pulumi.decodeInput(
        map['dataSets'],
        (value) => pulumi.decodeObjectList(value, PieChartDataSet.fromMap),
      ),
      showLabels: pulumi.decodeOptionalInput(
        map['showLabels'],
        pulumi.decodeBool,
      ),
    );
  }
}
