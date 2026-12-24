// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'column_response.dart';

/// A simplified layout that divides the available space into vertical columns and arranges a set of widgets vertically in each column.
class const ColumnLayoutResponse({
  /// The columns of content to display.
  required final pulumi.Input<List<ColumnResponse>> columns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns':
          pulumi.Input.mapInputValue<
            List<ColumnResponse>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<ColumnResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(value, ColumnResponse.fromMap),
      ),
    );
  }
}
