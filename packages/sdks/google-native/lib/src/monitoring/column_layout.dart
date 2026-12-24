// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'column.dart';

/// A simplified layout that divides the available space into vertical columns and arranges a set of widgets vertically in each column.
class const ColumnLayout({
  /// The columns of content to display.
  final pulumi.Input<List<Column>?>? columns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns':
          ?pulumi.Input.mapOptionalInputValue<
            List<Column>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) => pulumi.Input.encodeList<Column, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeOptionalInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(value, Column.fromMap),
      ),
    );
  }
}
