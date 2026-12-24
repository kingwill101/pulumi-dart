// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MigrationJobObjectsConfigSourceObjectsConfigObjectConfigObjectIdentifier({
  /// The database name. Required only if the object uses
  /// a database name as part of its unique identifier.
  final pulumi.Input<String?>? database,

  /// The schema name. Required only if the object uses
  /// a schema name as part of its unique identifier.
  final pulumi.Input<String?>? schema,

  /// The table name. Required only if the object is a level
  /// below database or schema.
  final pulumi.Input<String?>? table,

  /// The category of the migration job object: `DATABASE`,
  /// `SCHEMA`, or `TABLE`.
  /// Possible values are: `DATABASE`, `SCHEMA`, `TABLE`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': ?database,
      'schema': ?schema,
      'table': ?table,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeOptionalInput(
        map['database'],
        pulumi.decodeString,
      ),
      schema: pulumi.decodeOptionalInput(map['schema'], pulumi.decodeString),
      table: pulumi.decodeOptionalInput(map['table'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
