// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_server_database_resource_properties.dart';

/// {@template pulumi_azurearcdata_sql_server_database_args_doc}
/// The set of arguments for SqlServerDatabase.
/// {@endtemplate}
/// {@macro pulumi_azurearcdata_sql_server_database_args_doc}
class const SqlServerDatabaseArgs({
  /// Name of the database
  final pulumi.Input<String?>? databaseName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Properties of Arc Sql Server database
  required final pulumi.Input<SqlServerDatabaseResourceProperties> properties,

  /// The name of the Azure resource group
  required final pulumi.Input<String> resourceGroupName,

  /// Name of SQL Server Instance
  required final pulumi.Input<String> sqlServerInstanceName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': ?databaseName,
      'location': ?location,
      'properties':
          pulumi.Input.mapInputValue<
            SqlServerDatabaseResourceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'sqlServerInstanceName': sqlServerInstanceName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        SqlServerDatabaseResourceProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlServerInstanceName: pulumi.decodeInput(
        map['sqlServerInstanceName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
