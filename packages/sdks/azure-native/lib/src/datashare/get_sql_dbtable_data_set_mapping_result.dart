// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getSqlDBTableDataSetMapping.
class const GetSqlDBTableDataSetMappingResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The id of the source data set.
  final String? dataSetId,

  /// Gets the status of the data set mapping.
  final String? dataSetMappingStatus,

  /// DatabaseName name of the sink data set
  final String? databaseName,

  /// The resource id of the azure resource
  final String? id,

  /// Kind of data set mapping.
  /// Expected value is 'SqlDBTable'.
  final String? kind,

  /// Name of the azure resource
  final String? name,

  /// Provisioning state of the data set mapping.
  final String? provisioningState,

  /// Schema of the table. Default value is dbo.
  final String? schemaName,

  /// Resource id of SQL server
  final String? sqlServerResourceId,

  /// System Data of the Azure resource.
  final SystemDataResponse? systemData,

  /// SQL DB table name.
  final String? tableName,

  /// Type of the azure resource
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'dataSetId': ?dataSetId,
      'dataSetMappingStatus': ?dataSetMappingStatus,
      'databaseName': ?databaseName,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'schemaName': ?schemaName,
      'sqlServerResourceId': ?sqlServerResourceId,
      'systemData': ?systemData?.toMap(),
      'tableName': ?tableName,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      dataSetId: pulumi.decodeOptional(map['dataSetId'], pulumi.decodeString),
      dataSetMappingStatus: pulumi.decodeOptional(
        map['dataSetMappingStatus'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptional(
        map['databaseName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      schemaName: pulumi.decodeOptional(map['schemaName'], pulumi.decodeString),
      sqlServerResourceId: pulumi.decodeOptional(
        map['sqlServerResourceId'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tableName: pulumi.decodeOptional(map['tableName'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
