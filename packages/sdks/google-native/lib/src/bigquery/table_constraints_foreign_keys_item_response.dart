// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_constraints_foreign_keys_item_column_references_item_response.dart';
import 'table_constraints_foreign_keys_item_referenced_table_response.dart';

class const TableConstraintsForeignKeysItemResponse({
  required final pulumi.Input<
    List<TableConstraintsForeignKeysItemColumnReferencesItemResponse>
  >
  columnReferences,
  required final pulumi.Input<String> name,
  required final pulumi.Input<
    TableConstraintsForeignKeysItemReferencedTableResponse
  >
  referencedTable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnReferences':
          pulumi.Input.mapInputValue<
            List<TableConstraintsForeignKeysItemColumnReferencesItemResponse>,
            List<Map<String, dynamic>>
          >(
            columnReferences,
            (value) =>
                pulumi.Input.encodeList<
                  TableConstraintsForeignKeysItemColumnReferencesItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'referencedTable':
          pulumi.Input.mapInputValue<
            TableConstraintsForeignKeysItemReferencedTableResponse,
            Map<String, dynamic>
          >(referencedTable, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnReferences: pulumi.decodeInput(
        map['columnReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          TableConstraintsForeignKeysItemColumnReferencesItemResponse.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      referencedTable: pulumi.decodeObjectInput(
        map['referencedTable'],
        TableConstraintsForeignKeysItemReferencedTableResponse.fromMap,
      ),
    );
  }
}
