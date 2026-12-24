// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'column_settings.dart';
import 'table_data_set.dart';
import 'time_series_table_metric_visualization.dart';

/// A table that displays time series data.
class const TimeSeriesTable({
  /// Optional. The list of the persistent column settings for the table.
  final pulumi.Input<List<ColumnSettings>?>? columnSettings,

  /// The data displayed in this table.
  required final pulumi.Input<List<TableDataSet>> dataSets,

  /// Optional. Store rendering strategy
  final pulumi.Input<TimeSeriesTableMetricVisualization?>? metricVisualization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ColumnSettings>,
            List<Map<String, dynamic>>
          >(
            columnSettings,
            (value) =>
                pulumi.Input.encodeList<ColumnSettings, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'dataSets':
          pulumi.Input.mapInputValue<
            List<TableDataSet>,
            List<Map<String, dynamic>>
          >(
            dataSets,
            (value) =>
                pulumi.Input.encodeList<TableDataSet, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'metricVisualization':
          ?pulumi.Input.mapOptionalInputValue<
            TimeSeriesTableMetricVisualization,
            String
          >(metricVisualization, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnSettings: pulumi.decodeOptionalInput(
        map['columnSettings'],
        (value) => pulumi.decodeObjectList(value, ColumnSettings.fromMap),
      ),
      dataSets: pulumi.decodeInput(
        map['dataSets'],
        (value) => pulumi.decodeObjectList(value, TableDataSet.fromMap),
      ),
      metricVisualization: pulumi.decodeEnumOptionalInput(
        map['metricVisualization'],
        TimeSeriesTableMetricVisualization.fromValue,
      ),
    );
  }
}
