// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_account.dart';

/// {@template pulumi_operationalinsights_storage_insight_config_args_doc}
/// The set of arguments for StorageInsightConfig.
/// {@endtemplate}
/// {@macro pulumi_operationalinsights_storage_insight_config_args_doc}
class const StorageInsightConfigArgs({
  /// The names of the blob containers that the workspace should read
  final pulumi.Input<List<String>?>? containers,

  /// The ETag of the storage insight.
  final pulumi.Input<String?>? eTag,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The storage account connection details
  required final pulumi.Input<StorageAccount> storageAccount,

  /// Name of the storageInsightsConfigs resource
  final pulumi.Input<String?>? storageInsightName,

  /// The names of the Azure tables that the workspace should read
  final pulumi.Input<List<String>?>? tables,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containers': ?containers,
      'eTag': ?eTag,
      'resourceGroupName': resourceGroupName,
      'storageAccount':
          pulumi.Input.mapInputValue<StorageAccount, Map<String, dynamic>>(
            storageAccount,
            (value) => value.toMap(),
          ),
      'storageInsightName': ?storageInsightName,
      'tables': ?tables,
      'tags': ?tags,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containers: pulumi.decodeOptionalInput(
        map['containers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageAccount: pulumi.decodeObjectInput(
        map['storageAccount'],
        StorageAccount.fromMap,
      ),
      storageInsightName: pulumi.decodeOptionalInput(
        map['storageInsightName'],
        pulumi.decodeString,
      ),
      tables: pulumi.decodeOptionalInput(
        map['tables'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
