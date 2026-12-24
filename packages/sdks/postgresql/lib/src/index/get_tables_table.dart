// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTablesTable({
  /// The table name.
  required final pulumi.Input<String> objectName,

  /// The parent schema.
  required final pulumi.Input<String> schemaName,

  /// The table type as defined in ``information_schema.tables``.
  required final pulumi.Input<String> tableType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'objectName': objectName,
      'schemaName': schemaName,
      'tableType': tableType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectName: pulumi.decodeInput(map['objectName'], pulumi.decodeString),
      schemaName: pulumi.decodeInput(map['schemaName'], pulumi.decodeString),
      tableType: pulumi.decodeInput(map['tableType'], pulumi.decodeString),
    );
  }
}
