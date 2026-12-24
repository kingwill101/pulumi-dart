// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Database specific information for MySQL to Azure Database for MySQL migration task inputs
class const MigrateMySqlAzureDbForMySqlSyncDatabaseInputResponse({
  /// Migration settings which tune the migration behavior
  final pulumi.Input<Map<String, String>?>? migrationSetting,

  /// Name of the database
  final pulumi.Input<String?>? name,

  /// Source settings to tune source endpoint migration behavior
  final pulumi.Input<Map<String, String>?>? sourceSetting,

  /// Mapping of source to target tables
  final pulumi.Input<Map<String, String>?>? tableMap,

  /// Name of target database. Note: Target database will be truncated before starting migration.
  final pulumi.Input<String?>? targetDatabaseName,

  /// Target settings to tune target endpoint migration behavior
  final pulumi.Input<Map<String, String>?>? targetSetting,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'migrationSetting': ?migrationSetting,
      'name': ?name,
      'sourceSetting': ?sourceSetting,
      'tableMap': ?tableMap,
      'targetDatabaseName': ?targetDatabaseName,
      'targetSetting': ?targetSetting,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      migrationSetting: pulumi.decodeOptionalInput(
        map['migrationSetting'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
