// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Options to configure rule type EntityMove. The rule is used to move an entity to a new schema. The rule filter field can refer to one or more entities. The rule scope can be one of: Table, Column, Constraint, Index, View, Function, Stored Procedure, Materialized View, Sequence, UDT
class const EntityMoveResponse({
  /// The new schema
  required final pulumi.Input<String> newSchema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'newSchema': newSchema};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      newSchema: pulumi.decodeInput(map['newSchema'], pulumi.decodeString),
    );
  }
}
