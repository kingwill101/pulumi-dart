// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_table_constraints_foreign_key.dart';
import 'table_table_constraints_primary_key.dart';

class const TableTableConstraints({
  /// Present only if the table has a foreign key.
  /// The foreign key is not enforced.
  /// Structure is documented below.
  final pulumi.Input<List<TableTableConstraintsForeignKey>?>? foreignKeys,

  /// Represents the primary key constraint
  /// on a table's columns. Present only if the table has a primary key.
  /// The primary key is not enforced.
  /// Structure is documented below.
  final pulumi.Input<TableTableConstraintsPrimaryKey?>? primaryKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'foreignKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<TableTableConstraintsForeignKey>,
            List<Map<String, dynamic>>
          >(
            foreignKeys,
            (value) =>
                pulumi.Input.encodeList<
                  TableTableConstraintsForeignKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'primaryKey':
          ?pulumi.Input.mapOptionalInputValue<
            TableTableConstraintsPrimaryKey,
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
          TableTableConstraintsForeignKey.fromMap,
        ),
      ),
      primaryKey: pulumi.decodeOptionalObjectInput(
        map['primaryKey'],
        TableTableConstraintsPrimaryKey.fromMap,
      ),
    );
  }
}
