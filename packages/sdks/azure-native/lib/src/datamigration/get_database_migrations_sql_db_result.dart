// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_migration_properties_sql_db_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDatabaseMigrationsSqlDb.
class const GetDatabaseMigrationsSqlDbResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,
  final String? id,
  final String? name,

  /// Database Migration Resource properties for SQL database.
  final DatabaseMigrationPropertiesSqlDbResponse? properties,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'properties': ?properties?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        DatabaseMigrationPropertiesSqlDbResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
