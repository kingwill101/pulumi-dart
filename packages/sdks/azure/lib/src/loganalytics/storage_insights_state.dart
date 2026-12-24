// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering StorageInsights resources.
class const StorageInsightsState({
  /// The names of the blob containers that the workspace should read.
  final pulumi.Input<List<String>?>? blobContainerNames,

  /// The name which should be used for this Log Analytics Storage Insights. Changing this forces a new Log Analytics Storage Insights to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Log Analytics Storage Insights should exist. Changing this forces a new Log Analytics Storage Insights to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The ID of the Storage Account used by this Log Analytics Storage Insights.
  final pulumi.Input<String?>? storageAccountId,

  /// The storage access key to be used to connect to the storage account.
  final pulumi.Input<String?>? storageAccountKey,

  /// The names of the Azure tables that the workspace should read.
  final pulumi.Input<List<String>?>? tableNames,

  /// The ID of the Log Analytics Workspace within which the Storage Insights should exist. Changing this forces a new Log Analytics Storage Insights to be created.
  final pulumi.Input<String?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobContainerNames': ?blobContainerNames,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'storageAccountId': ?storageAccountId,
      'storageAccountKey': ?storageAccountKey,
      'tableNames': ?tableNames,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobContainerNames: pulumi.decodeOptionalInput(
        map['blobContainerNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageAccountKey: pulumi.decodeOptionalInput(
        map['storageAccountKey'],
        pulumi.decodeString,
      ),
      tableNames: pulumi.decodeOptionalInput(
        map['tableNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
