// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableConstraintsForeignKeysItemColumnReferencesItemResponse({
  required final pulumi.Input<String> referencedColumn,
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
