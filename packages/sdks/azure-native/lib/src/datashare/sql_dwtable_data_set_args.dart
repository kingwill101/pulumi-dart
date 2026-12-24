// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_sql_dwtable_data_set_args_doc}
/// The set of arguments for SqlDWTableDataSet.
/// {@endtemplate}
/// {@macro pulumi_datashare_sql_dwtable_data_set_args_doc}
class const SqlDWTableDataSetArgs({
  /// The name of the share account.
  required final pulumi.Input<String> accountName,

  /// The name of the dataSet.
  final pulumi.Input<String?>? dataSetName,

  /// DataWarehouse name of the source data set
  required final pulumi.Input<String> dataWarehouseName,

  /// Kind of data set.
  /// Expected value is 'SqlDWTable'.
  required final pulumi.Input<String> kind,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// Schema of the table. Default value is dbo.
  required final pulumi.Input<String> schemaName,

  /// The name of the share to add the data set to.
  required final pulumi.Input<String> shareName,

  /// Resource id of SQL server
  required final pulumi.Input<String> sqlServerResourceId,

  /// SQL DW table name.
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'dataSetName': ?dataSetName,
      'dataWarehouseName': dataWarehouseName,
      'kind': kind,
      'resourceGroupName': resourceGroupName,
      'schemaName': schemaName,
      'shareName': shareName,
      'sqlServerResourceId': sqlServerResourceId,
      'tableName': tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      dataSetName: pulumi.decodeOptionalInput(
        map['dataSetName'],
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
      shareName: pulumi.decodeInput(map['shareName'], pulumi.decodeString),
      sqlServerResourceId: pulumi.decodeInput(
        map['sqlServerResourceId'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
