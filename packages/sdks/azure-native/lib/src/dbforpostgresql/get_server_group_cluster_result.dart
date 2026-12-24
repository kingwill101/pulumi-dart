// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_properties_response.dart';
import 'server_group_cluster_auth_config_response.dart';
import 'server_group_cluster_data_encryption_response.dart';
import 'server_group_cluster_maintenance_window_response.dart';
import 'server_name_item_response.dart';
import 'simple_private_endpoint_connection_response.dart';
import 'system_data_response.dart';

/// Result data returned by getServerGroupCluster.
class const GetServerGroupClusterResult({
  /// Indicates whether the cluster was created using AAD authentication.
  final String? aadAuthEnabled,

  /// The administrator's login name of the servers in the cluster.
  final String? administratorLogin,

  /// Authentication configuration of a cluster.
  final ServerGroupClusterAuthConfigResponse? authConfig,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The Citus extension version on all cluster servers.
  final String? citusVersion,

  /// If public access is enabled on coordinator.
  final bool? coordinatorEnablePublicIpAccess,

  /// The edition of a coordinator server (default: GeneralPurpose). Required for creation.
  final String? coordinatorServerEdition,

  /// The storage of a server in MB. Required for creation. See https://learn.microsoft.com/azure/cosmos-db/postgresql/resources-compute for more information.
  final int? coordinatorStorageQuotaInMb,

  /// The vCores count of a server (max: 96). Required for creation. See https://learn.microsoft.com/azure/cosmos-db/postgresql/resources-compute for more information.
  final int? coordinatorVCores,

  /// The data encryption properties of a cluster.
  final ServerGroupClusterDataEncryptionResponse? dataEncryption,

  /// The database name of the cluster. Only one database per cluster is supported.
  final String? databaseName,

  /// The earliest restore point time (ISO8601 format) for the cluster.
  final String? earliestRestoreTime,

  /// If cluster backup is stored in another Azure region in addition to the copy of the backup stored in the cluster's region. Enabled only at the time of cluster creation.
  final bool? enableGeoBackup,

  /// If high availability (HA) is enabled or not for the cluster.
  final bool? enableHa,

  /// If distributed tables are placed on coordinator or not. Should be set to 'true' on single node clusters. Requires shard rebalancing after value is changed.
  final bool? enableShardsOnCoordinator,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Describes the identity of the cluster.
  final IdentityPropertiesResponse? identity,

  /// The geo-location where the resource lives
  final String? location,

  /// Maintenance window of a cluster.
  final ServerGroupClusterMaintenanceWindowResponse? maintenanceWindow,

  /// The name of the resource
  final String? name,

  /// Worker node count of the cluster. When node count is 0, it represents a single node configuration with the ability to create distributed tables on that node. 2 or more worker nodes represent multi-node configuration. Node count value cannot be 1. Required for creation.
  final int? nodeCount,

  /// If public access is enabled on worker nodes.
  final bool? nodeEnablePublicIpAccess,

  /// The edition of a node server (default: MemoryOptimized).
  final String? nodeServerEdition,

  /// The storage in MB on each worker node. See https://learn.microsoft.com/azure/cosmos-db/postgresql/resources-compute for more information.
  final int? nodeStorageQuotaInMb,

  /// The compute in vCores on each worker node (max: 104). See https://learn.microsoft.com/azure/cosmos-db/postgresql/resources-compute for more information.
  final int? nodeVCores,

  /// Indicates whether the cluster was created with a password or using AAD authentication.
  final String? passwordEnabled,

  /// Date and time in UTC (ISO8601 format) for cluster restore.
  final String? pointInTimeUTC,

  /// The major PostgreSQL version on all cluster servers.
  final String? postgresqlVersion,

  /// Preferred primary availability zone (AZ) for all cluster servers.
  final String? preferredPrimaryZone,

  /// The private endpoint connections for a cluster.
  final List<SimplePrivateEndpointConnectionResponse>?
  privateEndpointConnections,

  /// Provisioning state of the cluster
  final String? provisioningState,

  /// The array of read replica clusters.
  final List<String>? readReplicas,

  /// The list of server names in the cluster
  final List<ServerNameItemResponse>? serverNames,

  /// The Azure region of source cluster for read replica clusters.
  final String? sourceLocation,

  /// The resource id of source cluster for read replica clusters.
  final String? sourceResourceId,

  /// A state of a cluster/server that is visible to user.
  final String? state,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadAuthEnabled': ?aadAuthEnabled,
      'administratorLogin': ?administratorLogin,
      'authConfig': ?authConfig?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'citusVersion': ?citusVersion,
      'coordinatorEnablePublicIpAccess': ?coordinatorEnablePublicIpAccess,
      'coordinatorServerEdition': ?coordinatorServerEdition,
      'coordinatorStorageQuotaInMb': ?coordinatorStorageQuotaInMb,
      'coordinatorVCores': ?coordinatorVCores,
      'dataEncryption': ?dataEncryption?.toMap(),
      'databaseName': ?databaseName,
      'earliestRestoreTime': ?earliestRestoreTime,
      'enableGeoBackup': ?enableGeoBackup,
      'enableHa': ?enableHa,
      'enableShardsOnCoordinator': ?enableShardsOnCoordinator,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'maintenanceWindow': ?maintenanceWindow?.toMap(),
      'name': ?name,
      'nodeCount': ?nodeCount,
      'nodeEnablePublicIpAccess': ?nodeEnablePublicIpAccess,
      'nodeServerEdition': ?nodeServerEdition,
      'nodeStorageQuotaInMb': ?nodeStorageQuotaInMb,
      'nodeVCores': ?nodeVCores,
      'passwordEnabled': ?passwordEnabled,
      'pointInTimeUTC': ?pointInTimeUTC,
      'postgresqlVersion': ?postgresqlVersion,
      'preferredPrimaryZone': ?preferredPrimaryZone,
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SimplePrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'readReplicas': ?readReplicas,
      'serverNames': ?switch (serverNames) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ServerNameItemResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'sourceLocation': ?sourceLocation,
      'sourceResourceId': ?sourceResourceId,
      'state': ?state,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadAuthEnabled: pulumi.decodeOptional(
        map['aadAuthEnabled'],
        pulumi.decodeString,
      ),
      administratorLogin: pulumi.decodeOptional(
        map['administratorLogin'],
        pulumi.decodeString,
      ),
      authConfig: pulumi.decodeNullableObject(
        map['authConfig'],
        ServerGroupClusterAuthConfigResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      citusVersion: pulumi.decodeOptional(
        map['citusVersion'],
        pulumi.decodeString,
      ),
      coordinatorEnablePublicIpAccess: pulumi.decodeOptional(
        map['coordinatorEnablePublicIpAccess'],
        pulumi.decodeBool,
      ),
      coordinatorServerEdition: pulumi.decodeOptional(
        map['coordinatorServerEdition'],
        pulumi.decodeString,
      ),
      coordinatorStorageQuotaInMb: pulumi.decodeOptional(
        map['coordinatorStorageQuotaInMb'],
        pulumi.decodeInt,
      ),
      coordinatorVCores: pulumi.decodeOptional(
        map['coordinatorVCores'],
        pulumi.decodeInt,
      ),
      dataEncryption: pulumi.decodeNullableObject(
        map['dataEncryption'],
        ServerGroupClusterDataEncryptionResponse.fromMap,
      ),
      databaseName: pulumi.decodeOptional(
        map['databaseName'],
        pulumi.decodeString,
      ),
      earliestRestoreTime: pulumi.decodeOptional(
        map['earliestRestoreTime'],
        pulumi.decodeString,
      ),
      enableGeoBackup: pulumi.decodeOptional(
        map['enableGeoBackup'],
        pulumi.decodeBool,
      ),
      enableHa: pulumi.decodeOptional(map['enableHa'], pulumi.decodeBool),
      enableShardsOnCoordinator: pulumi.decodeOptional(
        map['enableShardsOnCoordinator'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityPropertiesResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maintenanceWindow: pulumi.decodeNullableObject(
        map['maintenanceWindow'],
        ServerGroupClusterMaintenanceWindowResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeCount: pulumi.decodeOptional(map['nodeCount'], pulumi.decodeInt),
      nodeEnablePublicIpAccess: pulumi.decodeOptional(
        map['nodeEnablePublicIpAccess'],
        pulumi.decodeBool,
      ),
      nodeServerEdition: pulumi.decodeOptional(
        map['nodeServerEdition'],
        pulumi.decodeString,
      ),
      nodeStorageQuotaInMb: pulumi.decodeOptional(
        map['nodeStorageQuotaInMb'],
        pulumi.decodeInt,
      ),
      nodeVCores: pulumi.decodeOptional(map['nodeVCores'], pulumi.decodeInt),
      passwordEnabled: pulumi.decodeOptional(
        map['passwordEnabled'],
        pulumi.decodeString,
      ),
      pointInTimeUTC: pulumi.decodeOptional(
        map['pointInTimeUTC'],
        pulumi.decodeString,
      ),
      postgresqlVersion: pulumi.decodeOptional(
        map['postgresqlVersion'],
        pulumi.decodeString,
      ),
      preferredPrimaryZone: pulumi.decodeOptional(
        map['preferredPrimaryZone'],
        pulumi.decodeString,
      ),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          SimplePrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      readReplicas: pulumi.decodeOptional(
        map['readReplicas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serverNames: pulumi.decodeOptional(
        map['serverNames'],
        (value) =>
            pulumi.decodeObjectList(value, ServerNameItemResponse.fromMap),
      ),
      sourceLocation: pulumi.decodeOptional(
        map['sourceLocation'],
        pulumi.decodeString,
      ),
      sourceResourceId: pulumi.decodeOptional(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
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
