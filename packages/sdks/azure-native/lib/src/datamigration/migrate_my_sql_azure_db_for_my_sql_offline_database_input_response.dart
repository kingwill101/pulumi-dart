// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Database specific information for offline MySQL to Azure Database for MySQL migration task inputs
class const MigrateMySqlAzureDbForMySqlOfflineDatabaseInputResponse({
  /// Name of the database
  final pulumi.Input<String?>? name,

  /// Mapping of source to target tables
  final pulumi.Input<Map<String, String>?>? tableMap,

  /// Name of target database. Note: Target database will be truncated before starting migration.
  final pulumi.Input<String?>? targetDatabaseName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'tableMap': ?tableMap,
      'targetDatabaseName': ?targetDatabaseName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
