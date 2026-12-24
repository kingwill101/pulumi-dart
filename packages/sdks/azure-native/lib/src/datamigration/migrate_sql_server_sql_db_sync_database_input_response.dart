// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Database specific information for SQL to Azure SQL DB sync migration task inputs
class const MigrateSqlServerSqlDbSyncDatabaseInputResponse({
  /// Unique identifier for database
  final pulumi.Input<String?>? id,

  /// Migration settings which tune the migration behavior
  final pulumi.Input<Map<String, String>?>? migrationSetting,

  /// Name of database
  final pulumi.Input<String?>? name,

  /// Schema name to be migrated
  final pulumi.Input<String?>? schemaName,

  /// Source settings to tune source endpoint migration behavior
  final pulumi.Input<Map<String, String>?>? sourceSetting,

  /// Mapping of source to target tables
  final pulumi.Input<Map<String, String>?>? tableMap,

  /// Target database name
  final pulumi.Input<String?>? targetDatabaseName,

  /// Target settings to tune target endpoint migration behavior
  final pulumi.Input<Map<String, String>?>? targetSetting,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'migrationSetting': ?migrationSetting,
      'name': ?name,
      'schemaName': ?schemaName,
      'sourceSetting': ?sourceSetting,
      'tableMap': ?tableMap,
      'targetDatabaseName': ?targetDatabaseName,
      'targetSetting': ?targetSetting,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      migrationSetting: pulumi.decodeOptionalInput(
        map['migrationSetting'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      schemaName: pulumi.decodeOptionalInput(
        map['schemaName'],
        pulumi.decodeString,
      ),
      sourceSetting: pulumi.decodeOptionalInput(
        map['sourceSetting'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tableMap: pulumi.decodeOptionalInput(
        map['tableMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetDatabaseName: pulumi.decodeOptionalInput(
        map['targetDatabaseName'],
        pulumi.decodeString,
      ),
      targetSetting: pulumi.decodeOptionalInput(
        map['targetSetting'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
