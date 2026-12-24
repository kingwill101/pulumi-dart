// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_loganalytics_linked_storage_account_linked_storage_account_args_doc}
/// The set of arguments for LinkedStorageAccount.
/// {@endtemplate}
/// {@macro pulumi_loganalytics_linked_storage_account_linked_storage_account_args_doc}
class const LinkedStorageAccountArgs({
  /// The data source type which should be used for this Log Analytics Linked Storage Account. Possible values are `CustomLogs`, `AzureWatson`, `Query`, `Ingestion` and `Alerts`. Changing this forces a new Log Analytics Linked Storage Account to be created.
  required final pulumi.Input<String> dataSourceType,

  /// The name of the Resource Group where the Log Analytics Linked Storage Account should exist. Changing this forces a new Log Analytics Linked Storage Account to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The storage account resource ids to be linked.
  required final pulumi.Input<List<String>> storageAccountIds,

  /// The resource ID of the Log Analytics Workspace. Changing this forces a new Log Analytics Linked Storage Account to be created.
  final pulumi.Input<String?>? workspaceId,
  final pulumi.Input<String?>? workspaceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSourceType': dataSourceType,
      'resourceGroupName': resourceGroupName,
      'storageAccountIds': storageAccountIds,
      'workspaceId': ?workspaceId,
      'workspaceResourceId': ?workspaceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSourceType: pulumi.decodeInput(
        map['dataSourceType'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageAccountIds: pulumi.decodeInput(
        map['storageAccountIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
      workspaceResourceId: pulumi.decodeOptionalInput(
        map['workspaceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
