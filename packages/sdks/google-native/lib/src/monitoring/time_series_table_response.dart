// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'column_settings_response.dart';
import 'table_data_set_response.dart';

/// A table that displays time series data.
class const TimeSeriesTableResponse({
  /// Optional. The list of the persistent column settings for the table.
  required final pulumi.Input<List<ColumnSettingsResponse>> columnSettings,

  /// The data displayed in this table.
  required final pulumi.Input<List<TableDataSetResponse>> dataSets,

  /// Optional. Store rendering strategy
  required final pulumi.Input<String> metricVisualization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnSettings':
          pulumi.Input.mapInputValue<
            List<ColumnSettingsResponse>,
            List<Map<String, dynamic>>
          >(
            columnSettings,
            (value) =>
                pulumi.Input.encodeList<
                  ColumnSettingsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataSets':
          pulumi.Input.mapInputValue<
            List<TableDataSetResponse>,
            List<Map<String, dynamic>>
          >(
            dataSets,
            (value) =>
                pulumi.Input.encodeList<
                  TableDataSetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metricVisualization': metricVisualization,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnSettings: pulumi.decodeInput(
        map['columnSettings'],
        (value) =>
            pulumi.decodeObjectList(value, ColumnSettingsResponse.fromMap),
      ),
      dataSets: pulumi.decodeInput(
        map['dataSets'],
        (value) => pulumi.decodeObjectList(value, TableDataSetResponse.fromMap),
      ),
      metricVisualization: pulumi.decodeInput(
        map['metricVisualization'],
        pulumi.decodeString,
      ),
    );
  }
}
