// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_constraints_foreign_keys_item_column_references_item.dart';
import 'table_constraints_foreign_keys_item_referenced_table.dart';

class const TableConstraintsForeignKeysItem({
  final pulumi.Input<
    List<TableConstraintsForeignKeysItemColumnReferencesItem>?
  >?
  columnReferences,
  final pulumi.Input<String?>? name,
  final pulumi.Input<TableConstraintsForeignKeysItemReferencedTable?>?
  referencedTable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<TableConstraintsForeignKeysItemColumnReferencesItem>,
            List<Map<String, dynamic>>
          >(
            columnReferences,
            (value) =>
                pulumi.Input.encodeList<
                  TableConstraintsForeignKeysItemColumnReferencesItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'referencedTable':
          ?pulumi.Input.mapOptionalInputValue<
            TableConstraintsForeignKeysItemReferencedTable,
            Map<String, dynamic>
          >(referencedTable, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnReferences: pulumi.decodeOptionalInput(
        map['columnReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          TableConstraintsForeignKeysItemColumnReferencesItem.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      referencedTable: pulumi.decodeOptionalObjectInput(
        map['referencedTable'],
        TableConstraintsForeignKeysItemReferencedTable.fromMap,
      ),
    );
  }
}
