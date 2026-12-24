// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_sql_dwtable_data_set_mapping_args_doc}
/// The set of arguments for SqlDWTableDataSetMapping.
/// {@endtemplate}
/// {@macro pulumi_datashare_sql_dwtable_data_set_mapping_args_doc}
class const SqlDWTableDataSetMappingArgs({
  /// The name of the share account.
  required final pulumi.Input<String> accountName,

  /// The id of the source data set.
  required final pulumi.Input<String> dataSetId,

  /// The name of the data set mapping to be created.
  final pulumi.Input<String?>? dataSetMappingName,

  /// DataWarehouse name of the source data set
  required final pulumi.Input<String> dataWarehouseName,

  /// Kind of data set mapping.
  /// Expected value is 'SqlDWTable'.
  required final pulumi.Input<String> kind,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// Schema of the table. Default value is dbo.
  required final pulumi.Input<String> schemaName,

  /// The name of the share subscription which will hold the data set sink.
  required final pulumi.Input<String> shareSubscriptionName,

  /// Resource id of SQL server
  required final pulumi.Input<String> sqlServerResourceId,

  /// SQL DW table name.
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'dataSetId': dataSetId,
      'dataSetMappingName': ?dataSetMappingName,
      'dataWarehouseName': dataWarehouseName,
      'kind': kind,
      'resourceGroupName': resourceGroupName,
      'schemaName': schemaName,
      'shareSubscriptionName': shareSubscriptionName,
      'sqlServerResourceId': sqlServerResourceId,
      'tableName': tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      dataSetId: pulumi.decodeInput(map['dataSetId'], pulumi.decodeString),
      dataSetMappingName: pulumi.decodeOptionalInput(
        map['dataSetMappingName'],
        pulumi.decodeString,
      ),
      dataWarehouseName: pulumi.decodeInput(
        map['dataWarehouseName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schemaName: pulumi.decodeInput(map['schemaName'], pulumi.decodeString),
      shareSubscriptionName: pulumi.decodeInput(
        map['shareSubscriptionName'],
        pulumi.decodeString,
      ),
      sqlServerResourceId: pulumi.decodeInput(
        map['sqlServerResourceId'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
