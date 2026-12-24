// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableTableConstraintsForeignKeyColumnReferences({
  /// The column in the primary key that are
  /// referenced by the referencingColumn
  required final pulumi.Input<String> referencedColumn,

  /// The column that composes the foreign key.
  required final pulumi.Input<String> referencingColumn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'referencedColumn': referencedColumn,
      'referencingColumn': referencingColumn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      referencedColumn: pulumi.decodeInput(
        map['referencedColumn'],
        pulumi.decodeString,
      ),
      referencingColumn: pulumi.decodeInput(
        map['referencingColumn'],
        pulumi.decodeString,
      ),
    );
  }
}
