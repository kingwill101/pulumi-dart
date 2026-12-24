// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_loganalytics_storage_insights_storage_insights_args_doc}
/// The set of arguments for StorageInsights.
/// {@endtemplate}
/// {@macro pulumi_loganalytics_storage_insights_storage_insights_args_doc}
class const StorageInsightsArgs({
  /// The names of the blob containers that the workspace should read.
  final pulumi.Input<List<String>?>? blobContainerNames,

  /// The name which should be used for this Log Analytics Storage Insights. Changing this forces a new Log Analytics Storage Insights to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Log Analytics Storage Insights should exist. Changing this forces a new Log Analytics Storage Insights to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The ID of the Storage Account used by this Log Analytics Storage Insights.
  required final pulumi.Input<String> storageAccountId,

  /// The storage access key to be used to connect to the storage account.
  required final pulumi.Input<String> storageAccountKey,

  /// The names of the Azure tables that the workspace should read.
  final pulumi.Input<List<String>?>? tableNames,

  /// The ID of the Log Analytics Workspace within which the Storage Insights should exist. Changing this forces a new Log Analytics Storage Insights to be created.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobContainerNames': ?blobContainerNames,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'storageAccountId': storageAccountId,
      'storageAccountKey': storageAccountKey,
      'tableNames': ?tableNames,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobContainerNames: pulumi.decodeOptionalInput(
        map['blobContainerNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageAccountKey: pulumi.decodeInput(
        map['storageAccountKey'],
        pulumi.decodeString,
      ),
      tableNames: pulumi.decodeOptionalInput(
        map['tableNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
