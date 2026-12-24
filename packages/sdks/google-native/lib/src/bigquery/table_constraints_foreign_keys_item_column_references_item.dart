// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableConstraintsForeignKeysItemColumnReferencesItem({
  final pulumi.Input<String?>? referencedColumn,
  final pulumi.Input<String?>? referencingColumn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'referencedColumn': ?referencedColumn,
      'referencingColumn': ?referencingColumn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      referencedColumn: pulumi.decodeOptionalInput(
        map['referencedColumn'],
        pulumi.decodeString,
      ),
      referencingColumn: pulumi.decodeOptionalInput(
        map['referencingColumn'],
        pulumi.decodeString,
      ),
    );
  }
}
