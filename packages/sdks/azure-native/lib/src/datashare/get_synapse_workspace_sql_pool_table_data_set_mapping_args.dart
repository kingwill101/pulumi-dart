// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_get_synapse_workspace_sql_pool_table_data_set_mapping_args_doc}
/// Arguments for getSynapseWorkspaceSqlPoolTableDataSetMapping.
/// {@endtemplate}
/// {@macro pulumi_datashare_get_synapse_workspace_sql_pool_table_data_set_mapping_args_doc}
class const GetSynapseWorkspaceSqlPoolTableDataSetMappingArgs({
  /// The name of the share account.
  required final pulumi.Input<String> accountName,

  /// The name of the dataSetMapping.
  required final pulumi.Input<String> dataSetMappingName,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the shareSubscription.
  required final pulumi.Input<String> shareSubscriptionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'dataSetMappingName': dataSetMappingName,
      'resourceGroupName': resourceGroupName,
      'shareSubscriptionName': shareSubscriptionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      dataSetMappingName: pulumi.decodeInput(
        map['dataSetMappingName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shareSubscriptionName: pulumi.decodeInput(
        map['shareSubscriptionName'],
        pulumi.decodeString,
      ),
    );
  }
}
