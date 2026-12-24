// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'standard_sql_struct_type_response.dart';

/// The data type of a variable such as a function argument. Examples include: * INT64: `{"typeKind": "INT64"}` * ARRAY: { "typeKind": "ARRAY", "arrayElementType": {"typeKind": "STRING"} } * STRUCT&gt;: { "typeKind": "STRUCT", "structType": { "fields": [ { "name": "x", "type": {"typeKind": "STRING"} }, { "name": "y", "type": { "typeKind": "ARRAY", "arrayElementType": {"typeKind": "DATE"} } } ] } }
class const StandardSqlDataTypeResponse({
  /// The type of the array's elements, if type_kind = "ARRAY".
  final pulumi.Input<StandardSqlDataTypeResponse?>? arrayElementType,

  /// The type of the range's elements, if type_kind = "RANGE".
  final pulumi.Input<StandardSqlDataTypeResponse?>? rangeElementType,

  /// The fields of this struct, in order, if type_kind = "STRUCT".
  required final pulumi.Input<StandardSqlStructTypeResponse> structType,

  /// The top level type of this field. Can be any GoogleSQL data type (e.g., "INT64", "DATE", "ARRAY").
  required final pulumi.Input<String> typeKind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arrayElementType':
          ?pulumi.Input.mapOptionalInputValue<
            StandardSqlDataTypeResponse,
            Map<String, dynamic>
          >(arrayElementType, (value) => value.toMap()),
      'rangeElementType':
          ?pulumi.Input.mapOptionalInputValue<
            StandardSqlDataTypeResponse,
            Map<String, dynamic>
          >(rangeElementType, (value) => value.toMap()),
      'structType':
          pulumi.Input.mapInputValue<
            StandardSqlStructTypeResponse,
            Map<String, dynamic>
          >(structType, (value) => value.toMap()),
      'typeKind': typeKind,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arrayElementType: pulumi.decodeOptionalObjectInput(
        map['arrayElementType'],
        StandardSqlDataTypeResponse.fromMap,
      ),
      rangeElementType: pulumi.decodeOptionalObjectInput(
        map['rangeElementType'],
        StandardSqlDataTypeResponse.fromMap,
      ),
      structType: pulumi.decodeObjectInput(
        map['structType'],
        StandardSqlStructTypeResponse.fromMap,
      ),
      typeKind: pulumi.decodeInput(map['typeKind'], pulumi.decodeString),
    );
  }
}
