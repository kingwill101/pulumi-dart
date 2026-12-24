// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'row_response.dart';

/// A simplified layout that divides the available space into rows and arranges a set of widgets horizontally in each row.
class const RowLayoutResponse({
  /// The rows of content to display.
  required final pulumi.Input<List<RowResponse>> rows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rows':
          pulumi.Input.mapInputValue<
            List<RowResponse>,
            List<Map<String, dynamic>>
          >(
            rows,
            (value) =>
                pulumi.Input.encodeList<RowResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rows: pulumi.decodeInput(
        map['rows'],
        (value) => pulumi.decodeObjectList(value, RowResponse.fromMap),
      ),
    );
  }
}
