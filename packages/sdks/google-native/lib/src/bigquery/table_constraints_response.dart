// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_constraints_foreign_keys_item_response.dart';
import 'table_constraints_primary_key_response.dart';

class const TableConstraintsResponse({
  /// [Optional] The foreign keys of the tables.
  required final pulumi.Input<List<TableConstraintsForeignKeysItemResponse>>
  foreignKeys,

  /// [Optional] The primary key of the table.
  required final pulumi.Input<TableConstraintsPrimaryKeyResponse> primaryKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'foreignKeys':
          pulumi.Input.mapInputValue<
            List<TableConstraintsForeignKeysItemResponse>,
            List<Map<String, dynamic>>
          >(
            foreignKeys,
            (value) =>
                pulumi.Input.encodeList<
                  TableConstraintsForeignKeysItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'primaryKey':
          pulumi.Input.mapInputValue<
            TableConstraintsPrimaryKeyResponse,
            Map<String, dynamic>
          >(primaryKey, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      foreignKeys: pulumi.decodeInput(
        map['foreignKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          TableConstraintsForeignKeysItemResponse.fromMap,
        ),
      ),
      primaryKey: pulumi.decodeObjectInput(
        map['primaryKey'],
        TableConstraintsPrimaryKeyResponse.fromMap,
      ),
    );
  }
}
