// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'standard_sql_field.dart';

/// The representation of a SQL STRUCT type.
class const StandardSqlStructType({
  /// Fields within the struct.
  final pulumi.Input<List<StandardSqlField>?>? fields,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fields':
          ?pulumi.Input.mapOptionalInputValue<
            List<StandardSqlField>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<StandardSqlField, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fields: pulumi.decodeOptionalInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(value, StandardSqlField.fromMap),
      ),
    );
  }
}
