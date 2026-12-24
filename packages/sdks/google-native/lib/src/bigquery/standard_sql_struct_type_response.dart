// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'standard_sql_field_response.dart';

/// The representation of a SQL STRUCT type.
class const StandardSqlStructTypeResponse({
  /// Fields within the struct.
  required final pulumi.Input<List<StandardSqlFieldResponse>> fields,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fields':
          pulumi.Input.mapInputValue<
            List<StandardSqlFieldResponse>,
            List<Map<String, dynamic>>
          >(
            fields,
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
      fields: pulumi.decodeInput(
        map['fields'],
        (value) =>
            pulumi.decodeObjectList(value, StandardSqlFieldResponse.fromMap),
      ),
    );
  }
}
