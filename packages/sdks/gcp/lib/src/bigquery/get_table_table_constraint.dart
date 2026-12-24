// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_table_table_constraint_foreign_key.dart';
import 'get_table_table_constraint_primary_key.dart';

class const GetTableTableConstraint({
  /// Present only if the table has a foreign key. The foreign key is not enforced.
  required final pulumi.Input<List<GetTableTableConstraintForeignKey>>
  foreignKeys,

  /// Represents a primary key constraint on a table's columns. Present only if the table has a primary key. The primary key is not enforced.
  required final pulumi.Input<List<GetTableTableConstraintPrimaryKey>>
  primaryKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'foreignKeys':
          pulumi.Input.mapInputValue<
            List<GetTableTableConstraintForeignKey>,
            List<Map<String, dynamic>>
          >(
            foreignKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetTableTableConstraintForeignKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'primaryKeys':
          pulumi.Input.mapInputValue<
            List<GetTableTableConstraintPrimaryKey>,
            List<Map<String, dynamic>>
          >(
            primaryKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetTableTableConstraintPrimaryKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      foreignKeys: pulumi.decodeInput(
        map['foreignKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTableTableConstraintForeignKey.fromMap,
        ),
      ),
      primaryKeys: pulumi.decodeInput(
        map['primaryKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTableTableConstraintPrimaryKey.fromMap,
        ),
      ),
    );
  }
}
