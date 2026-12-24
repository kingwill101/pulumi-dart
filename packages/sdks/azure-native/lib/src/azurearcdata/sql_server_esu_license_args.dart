// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_server_esu_license_properties.dart';

/// {@template pulumi_azurearcdata_sql_server_esu_license_args_doc}
/// The set of arguments for SqlServerEsuLicense.
/// {@endtemplate}
/// {@macro pulumi_azurearcdata_sql_server_esu_license_args_doc}
class const SqlServerEsuLicenseArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// SQL Server ESU license properties
  required final pulumi.Input<SqlServerEsuLicenseProperties> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of SQL Server ESU License
  final pulumi.Input<String?>? sqlServerEsuLicenseName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'properties':
          pulumi.Input.mapInputValue<
            SqlServerEsuLicenseProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'sqlServerEsuLicenseName': ?sqlServerEsuLicenseName,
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
        SqlServerEsuLicenseProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlServerEsuLicenseName: pulumi.decodeOptionalInput(
        map['sqlServerEsuLicenseName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
