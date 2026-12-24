// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'standard_sql_data_type_type_kind.dart';
import 'standard_sql_struct_type.dart';

/// The data type of a variable such as a function argument. Examples include: * INT64: `{"typeKind": "INT64"}` * ARRAY: { "typeKind": "ARRAY", "arrayElementType": {"typeKind": "STRING"} } * STRUCT&gt;: { "typeKind": "STRUCT", "structType": { "fields": [ { "name": "x", "type": {"typeKind": "STRING"} }, { "name": "y", "type": { "typeKind": "ARRAY", "arrayElementType": {"typeKind": "DATE"} } } ] } }
class const StandardSqlDataType({
  /// The type of the array's elements, if type_kind = "ARRAY".
  final pulumi.Input<StandardSqlDataType?>? arrayElementType,

  /// The type of the range's elements, if type_kind = "RANGE".
  final pulumi.Input<StandardSqlDataType?>? rangeElementType,

  /// The fields of this struct, in order, if type_kind = "STRUCT".
  final pulumi.Input<StandardSqlStructType?>? structType,

  /// The top level type of this field. Can be any GoogleSQL data type (e.g., "INT64", "DATE", "ARRAY").
  required final pulumi.Input<StandardSqlDataTypeTypeKind> typeKind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arrayElementType':
          ?pulumi.Input.mapOptionalInputValue<
            StandardSqlDataType,
            Map<String, dynamic>
          >(arrayElementType, (value) => value.toMap()),
      'rangeElementType':
          ?pulumi.Input.mapOptionalInputValue<
            StandardSqlDataType,
            Map<String, dynamic>
          >(rangeElementType, (value) => value.toMap()),
      'structType':
          ?pulumi.Input.mapOptionalInputValue<
            StandardSqlStructType,
            Map<String, dynamic>
          >(structType, (value) => value.toMap()),
      'typeKind':
          pulumi.Input.mapInputValue<StandardSqlDataTypeTypeKind, String>(
            typeKind,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arrayElementType: pulumi.decodeOptionalObjectInput(
        map['arrayElementType'],
        StandardSqlDataType.fromMap,
      ),
      rangeElementType: pulumi.decodeOptionalObjectInput(
        map['rangeElementType'],
        StandardSqlDataType.fromMap,
      ),
      structType: pulumi.decodeOptionalObjectInput(
        map['structType'],
        StandardSqlStructType.fromMap,
      ),
      typeKind: pulumi.decodeEnumInput(
        map['typeKind'],
        StandardSqlDataTypeTypeKind.fromValue,
      ),
    );
  }
}
