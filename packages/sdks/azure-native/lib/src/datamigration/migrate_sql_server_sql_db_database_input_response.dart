// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Database specific information for SQL to Azure SQL DB migration task inputs
class const MigrateSqlServerSqlDbDatabaseInputResponse({
  /// id of the database
  final pulumi.Input<String?>? id,

  /// Whether to set database read only before migration
  final pulumi.Input<bool?>? makeSourceDbReadOnly,

  /// Name of the database
  final pulumi.Input<String?>? name,

  /// Settings selected for DB schema migration.
  final pulumi.Input<dynamic>? schemaSetting,

  /// Mapping of source to target tables
  final pulumi.Input<Map<String, String>?>? tableMap,

  /// Name of target database. Note: Target database will be truncated before starting migration.
  final pulumi.Input<String?>? targetDatabaseName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'makeSourceDbReadOnly': ?makeSourceDbReadOnly,
      'name': ?name,
      'schemaSetting': ?schemaSetting,
      'tableMap': ?tableMap,
      'targetDatabaseName': ?targetDatabaseName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      makeSourceDbReadOnly: pulumi.decodeOptionalInput(
        map['makeSourceDbReadOnly'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      schemaSetting: pulumi.decodeOptionalInput(
        map['schemaSetting'],
        (value) => value,
      ),
      tableMap: pulumi.decodeOptionalInput(
        map['tableMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetDatabaseName: pulumi.decodeOptionalInput(
        map['targetDatabaseName'],
        pulumi.decodeString,
      ),
    );
  }
}
