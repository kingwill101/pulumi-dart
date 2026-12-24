// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamRuleSetObjectFilterSourceObjectIdentifierPostgresqlIdentifier({
  /// The schema name.
  required final pulumi.Input<String> schema,

  /// The table name.
  required final pulumi.Input<String> table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'schema': schema, 'table': table};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schema: pulumi.decodeInput(map['schema'], pulumi.decodeString),
      table: pulumi.decodeInput(map['table'], pulumi.decodeString),
    );
  }
}
