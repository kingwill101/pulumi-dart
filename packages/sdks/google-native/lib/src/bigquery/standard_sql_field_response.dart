// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'standard_sql_data_type_response.dart';

/// A field or a column.
class const StandardSqlFieldResponse({
  /// Optional. The name of this field. Can be absent for struct fields.
  required final pulumi.Input<String> name,

  /// Optional. The type of this parameter. Absent if not explicitly specified (e.g., CREATE FUNCTION statement can omit the return type; in this case the output parameter does not have this "type" field).
  required final pulumi.Input<StandardSqlDataTypeResponse> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'type':
          pulumi.Input.mapInputValue<
            StandardSqlDataTypeResponse,
            Map<String, dynamic>
          >(type, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeObjectInput(
        map['type'],
        StandardSqlDataTypeResponse.fromMap,
      ),
    );
  }
}
