// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_synapse_workspace_sql_pool_table_data_set_args_doc}
/// The set of arguments for SynapseWorkspaceSqlPoolTableDataSet.
/// {@endtemplate}
/// {@macro pulumi_datashare_synapse_workspace_sql_pool_table_data_set_args_doc}
class const SynapseWorkspaceSqlPoolTableDataSetArgs({
  /// The name of the share account.
  required final pulumi.Input<String> accountName,

  /// The name of the dataSet.
  final pulumi.Input<String?>? dataSetName,

  /// Kind of data set.
  /// Expected value is 'SynapseWorkspaceSqlPoolTable'.
  required final pulumi.Input<String> kind,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the share to add the data set to.
  required final pulumi.Input<String> shareName,

  /// Resource id of the Synapse Workspace SQL Pool Table
  required final pulumi.Input<String> synapseWorkspaceSqlPoolTableResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'dataSetName': ?dataSetName,
      'kind': kind,
      'resourceGroupName': resourceGroupName,
      'shareName': shareName,
      'synapseWorkspaceSqlPoolTableResourceId':
          synapseWorkspaceSqlPoolTableResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      dataSetName: pulumi.decodeOptionalInput(
        map['dataSetName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shareName: pulumi.decodeInput(map['shareName'], pulumi.decodeString),
      synapseWorkspaceSqlPoolTableResourceId: pulumi.decodeInput(
        map['synapseWorkspaceSqlPoolTableResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
