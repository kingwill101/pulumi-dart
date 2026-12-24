// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_account_response.dart';
import 'storage_insight_status_response.dart';

/// Result data returned by getStorageInsightConfig.
class const GetStorageInsightConfigResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The names of the blob containers that the workspace should read
  final List<String>? containers,

  /// The ETag of the storage insight.
  final String? eTag,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// The status of the storage insight
  final StorageInsightStatusResponse? status,

  /// The storage account connection details
  final StorageAccountResponse? storageAccount,

  /// The names of the Azure tables that the workspace should read
  final List<String>? tables,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'containers': ?containers,
      'eTag': ?eTag,
      'id': ?id,
      'name': ?name,
      'status': ?status?.toMap(),
      'storageAccount': ?storageAccount?.toMap(),
      'tables': ?tables,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      containers: pulumi.decodeOptional(
        map['containers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      eTag: pulumi.decodeOptional(map['eTag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      status: pulumi.decodeNullableObject(
        map['status'],
        StorageInsightStatusResponse.fromMap,
      ),
      storageAccount: pulumi.decodeNullableObject(
        map['storageAccount'],
        StorageAccountResponse.fromMap,
      ),
      tables: pulumi.decodeOptional(
        map['tables'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
