// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_table_constraints_foreign_key_column_references.dart';
import 'table_table_constraints_foreign_key_referenced_table.dart';

class const TableTableConstraintsForeignKey({
  /// The pair of the foreign key column and primary key column.
  /// Structure is documented below.
  required final pulumi.Input<TableTableConstraintsForeignKeyColumnReferences>
  columnReferences,

  /// Set only if the foreign key constraint is named.
  final pulumi.Input<String?>? name,

  /// The table that holds the primary key
  /// and is referenced by this foreign key.
  /// Structure is documented below.
  required final pulumi.Input<TableTableConstraintsForeignKeyReferencedTable>
  referencedTable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnReferences':
          pulumi.Input.mapInputValue<
            TableTableConstraintsForeignKeyColumnReferences,
            Map<String, dynamic>
          >(columnReferences, (value) => value.toMap()),
      'name': ?name,
      'referencedTable':
          pulumi.Input.mapInputValue<
            TableTableConstraintsForeignKeyReferencedTable,
            Map<String, dynamic>
          >(referencedTable, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnReferences: pulumi.decodeObjectInput(
        map['columnReferences'],
        TableTableConstraintsForeignKeyColumnReferences.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      referencedTable: pulumi.decodeObjectInput(
        map['referencedTable'],
        TableTableConstraintsForeignKeyReferencedTable.fromMap,
      ),
    );
  }
}
