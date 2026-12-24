// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_table_table_constraint_foreign_key_column_reference.dart';
import 'get_table_table_constraint_foreign_key_referenced_table.dart';

class const GetTableTableConstraintForeignKey({
  /// The pair of the foreign key column and primary key column.
  required final pulumi.Input<
    List<GetTableTableConstraintForeignKeyColumnReference>
  >
  columnReferences,

  /// Set only if the foreign key constraint is named.
  required final pulumi.Input<String> name,

  /// The table that holds the primary key and is referenced by this foreign key.
  required final pulumi.Input<
    List<GetTableTableConstraintForeignKeyReferencedTable>
  >
  referencedTables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnReferences':
          pulumi.Input.mapInputValue<
            List<GetTableTableConstraintForeignKeyColumnReference>,
            List<Map<String, dynamic>>
          >(
            columnReferences,
            (value) =>
                pulumi.Input.encodeList<
                  GetTableTableConstraintForeignKeyColumnReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'referencedTables':
          pulumi.Input.mapInputValue<
            List<GetTableTableConstraintForeignKeyReferencedTable>,
            List<Map<String, dynamic>>
          >(
            referencedTables,
            (value) =>
                pulumi.Input.encodeList<
                  GetTableTableConstraintForeignKeyReferencedTable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnReferences: pulumi.decodeInput(
        map['columnReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTableTableConstraintForeignKeyColumnReference.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      referencedTables: pulumi.decodeInput(
        map['referencedTables'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTableTableConstraintForeignKeyReferencedTable.fromMap,
        ),
      ),
    );
  }
}
