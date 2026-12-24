// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_server_availability_group_resource_properties.dart';

/// {@template pulumi_azurearcdata_sql_server_availability_group_args_doc}
/// The set of arguments for SqlServerAvailabilityGroup.
/// {@endtemplate}
/// {@macro pulumi_azurearcdata_sql_server_availability_group_args_doc}
class const SqlServerAvailabilityGroupArgs({
  /// Name of SQL Availability Group
  final pulumi.Input<String?>? availabilityGroupName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Properties of Arc Sql Server availability group
  required final pulumi.Input<SqlServerAvailabilityGroupResourceProperties>
  properties,

  /// The name of the Azure resource group
  required final pulumi.Input<String> resourceGroupName,

  /// Name of SQL Server Instance
  required final pulumi.Input<String> sqlServerInstanceName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityGroupName': ?availabilityGroupName,
      'location': ?location,
      'properties':
          pulumi.Input.mapInputValue<
            SqlServerAvailabilityGroupResourceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'sqlServerInstanceName': sqlServerInstanceName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityGroupName: pulumi.decodeOptionalInput(
        map['availabilityGroupName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        SqlServerAvailabilityGroupResourceProperties.fromMap,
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
