// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'insights_table_result_response_columns.dart';

/// Query results for table insights query.
class const InsightsTableResultResponse({
  /// Columns Metadata of the table
  final pulumi.Input<List<InsightsTableResultResponseColumns>?>? columns,

  /// Rows data of the table
  final pulumi.Input<List<List<String>>?>? rows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightsTableResultResponseColumns>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  InsightsTableResultResponseColumns,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rows': ?rows,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeOptionalInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightsTableResultResponseColumns.fromMap,
        ),
      ),
      rows: pulumi.decodeOptionalInput(
        map['rows'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
    );
  }
}
