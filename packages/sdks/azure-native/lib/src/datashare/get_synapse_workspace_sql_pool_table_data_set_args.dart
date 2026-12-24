// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_get_synapse_workspace_sql_pool_table_data_set_args_doc}
/// Arguments for getSynapseWorkspaceSqlPoolTableDataSet.
/// {@endtemplate}
/// {@macro pulumi_datashare_get_synapse_workspace_sql_pool_table_data_set_args_doc}
class const GetSynapseWorkspaceSqlPoolTableDataSetArgs({
  /// The name of the share account.
  required final pulumi.Input<String> accountName,

  /// The name of the dataSet.
  required final pulumi.Input<String> dataSetName,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the share.
  required final pulumi.Input<String> shareName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'dataSetName': dataSetName,
      'resourceGroupName': resourceGroupName,
      'shareName': shareName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      dataSetName: pulumi.decodeInput(map['dataSetName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shareName: pulumi.decodeInput(map['shareName'], pulumi.decodeString),
    );
  }
}
