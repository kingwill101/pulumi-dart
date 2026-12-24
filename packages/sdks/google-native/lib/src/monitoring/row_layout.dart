// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'row.dart';

/// A simplified layout that divides the available space into rows and arranges a set of widgets horizontally in each row.
class const RowLayout({
  /// The rows of content to display.
  final pulumi.Input<List<Row>?>? rows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rows':
          ?pulumi.Input.mapOptionalInputValue<
            List<Row>,
            List<Map<String, dynamic>>
          >(
            rows,
            (value) => pulumi.Input.encodeList<Row, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rows: pulumi.decodeOptionalInput(
        map['rows'],
        (value) => pulumi.decodeObjectList(value, Row.fromMap),
      ),
    );
  }
}
