// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_constraints_foreign_keys_item.dart';
import 'table_constraints_primary_key.dart';

class const TableConstraints({
  /// [Optional] The foreign keys of the tables.
  final pulumi.Input<List<TableConstraintsForeignKeysItem>?>? foreignKeys,

  /// [Optional] The primary key of the table.
  final pulumi.Input<TableConstraintsPrimaryKey?>? primaryKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'foreignKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<TableConstraintsForeignKeysItem>,
            List<Map<String, dynamic>>
          >(
            foreignKeys,
            (value) =>
                pulumi.Input.encodeList<
                  TableConstraintsForeignKeysItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'primaryKey':
          ?pulumi.Input.mapOptionalInputValue<
            TableConstraintsPrimaryKey,
            Map<String, dynamic>
          >(primaryKey, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      foreignKeys: pulumi.decodeOptionalInput(
        map['foreignKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          TableConstraintsForeignKeysItem.fromMap,
        ),
      ),
      primaryKey: pulumi.decodeOptionalObjectInput(
        map['primaryKey'],
        TableConstraintsPrimaryKey.fromMap,
      ),
    );
  }
}
