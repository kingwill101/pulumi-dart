// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamRuleSetObjectFilterSourceObjectIdentifierMysqlIdentifier({
  /// The database name.
  required final pulumi.Input<String> database,

  /// The table name.
  required final pulumi.Input<String> table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'database': database, 'table': table};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      table: pulumi.decodeInput(map['table'], pulumi.decodeString),
    );
  }
}
