// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'git_catalog_response.dart';
import 'sync_stats_response.dart';
import 'system_data_response.dart';

/// Result data returned by getProjectCatalog.
class const GetProjectCatalogResult({
  /// Properties for an Azure DevOps catalog type.
  final GitCatalogResponse? adoGit,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The connection state of the catalog.
  final String? connectionState,

  /// Properties for a GitHub catalog type.
  final GitCatalogResponse? gitHub,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// When the catalog was last connected.
  final String? lastConnectionTime,

  /// Stats of the latest synchronization.
  final SyncStatsResponse? lastSyncStats,

  /// When the catalog was last synced.
  final String? lastSyncTime,

  /// The name of the resource
  final String? name,

  /// The provisioning state of the resource.
  final String? provisioningState,

  /// The synchronization state of the catalog.
  final String? syncState,

  /// Indicates the type of sync that is configured for the catalog.
  final String? syncType,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adoGit': ?adoGit?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'connectionState': ?connectionState,
      'gitHub': ?gitHub?.toMap(),
      'id': ?id,
      'lastConnectionTime': ?lastConnectionTime,
      'lastSyncStats': ?lastSyncStats?.toMap(),
      'lastSyncTime': ?lastSyncTime,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'syncState': ?syncState,
      'syncType': ?syncType,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adoGit: pulumi.decodeNullableObject(
        map['adoGit'],
        GitCatalogResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      connectionState: pulumi.decodeOptional(
        map['connectionState'],
        pulumi.decodeString,
      ),
      gitHub: pulumi.decodeNullableObject(
        map['gitHub'],
        GitCatalogResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastConnectionTime: pulumi.decodeOptional(
        map['lastConnectionTime'],
        pulumi.decodeString,
      ),
      lastSyncStats: pulumi.decodeNullableObject(
        map['lastSyncStats'],
        SyncStatsResponse.fromMap,
      ),
      lastSyncTime: pulumi.decodeOptional(
        map['lastSyncTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      syncState: pulumi.decodeOptional(map['syncState'], pulumi.decodeString),
      syncType: pulumi.decodeOptional(map['syncType'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
