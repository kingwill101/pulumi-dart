// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getSqlDWTableDataSet.
class const GetSqlDWTableDataSetResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Unique id for identifying a data set resource
  final String? dataSetId,

  /// DataWarehouse name of the source data set
  final String? dataWarehouseName,

  /// The resource id of the azure resource
  final String? id,

  /// Kind of data set.
  /// Expected value is 'SqlDWTable'.
  final String? kind,

  /// Name of the azure resource
  final String? name,

  /// Schema of the table. Default value is dbo.
  final String? schemaName,

  /// Resource id of SQL server
  final String? sqlServerResourceId,

  /// System Data of the Azure resource.
  final SystemDataResponse? systemData,

  /// SQL DW table name.
  final String? tableName,

  /// Type of the azure resource
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'dataSetId': ?dataSetId,
      'dataWarehouseName': ?dataWarehouseName,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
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
      dataWarehouseName: pulumi.decodeOptional(
        map['dataWarehouseName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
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
