// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'standard_sql_field_response.dart';

/// A table type
class const StandardSqlTableTypeResponse({
  /// The columns in this table type
  required final pulumi.Input<List<StandardSqlFieldResponse>> columns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns':
          pulumi.Input.mapInputValue<
            List<StandardSqlFieldResponse>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  StandardSqlFieldResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeInput(
        map['columns'],
        (value) =>
            pulumi.decodeObjectList(value, StandardSqlFieldResponse.fromMap),
      ),
    );
  }
}
