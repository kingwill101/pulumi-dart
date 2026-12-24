// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_server_license_properties.dart';

/// {@template pulumi_azurearcdata_sql_server_license_args_doc}
/// The set of arguments for SqlServerLicense.
/// {@endtemplate}
/// {@macro pulumi_azurearcdata_sql_server_license_args_doc}
class const SqlServerLicenseArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// SQL Server license properties
  required final pulumi.Input<SqlServerLicenseProperties> properties,

  /// The name of the Azure resource group
  required final pulumi.Input<String> resourceGroupName,

  /// Name of SQL Server License
  final pulumi.Input<String?>? sqlServerLicenseName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'properties':
          pulumi.Input.mapInputValue<
            SqlServerLicenseProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'sqlServerLicenseName': ?sqlServerLicenseName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        SqlServerLicenseProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlServerLicenseName: pulumi.decodeOptionalInput(
        map['sqlServerLicenseName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
