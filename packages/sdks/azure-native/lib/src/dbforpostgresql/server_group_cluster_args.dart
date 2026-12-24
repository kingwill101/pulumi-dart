// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_properties.dart';
import 'server_group_cluster_auth_config.dart';
import 'server_group_cluster_data_encryption.dart';
import 'server_group_cluster_maintenance_window.dart';

/// {@template pulumi_dbforpostgresql_server_group_cluster_args_doc}
/// The set of arguments for ServerGroupCluster.
/// {@endtemplate}
/// {@macro pulumi_dbforpostgresql_server_group_cluster_args_doc}
class const ServerGroupClusterArgs({
  /// The password of the administrator login. Required for creation.
  final pulumi.Input<String?>? administratorLoginPassword,

  /// Authentication configuration of a cluster.
  final pulumi.Input<ServerGroupClusterAuthConfig?>? authConfig,

  /// The Citus extension version on all cluster servers.
  final pulumi.Input<String?>? citusVersion,

  /// The name of the cluster.
  final pulumi.Input<String?>? clusterName,

  /// If public access is enabled on coordinator.
  final pulumi.Input<bool?>? coordinatorEnablePublicIpAccess,

  /// The edition of a coordinator server (default: GeneralPurpose). Required for creation.
  final pulumi.Input<String?>? coordinatorServerEdition,

  /// The storage of a server in MB. Required for creation. See https://learn.microsoft.com/azure/cosmos-db/postgresql/resources-compute for more information.
  final pulumi.Input<int?>? coordinatorStorageQuotaInMb,

  /// The vCores count of a server (max: 96). Required for creation. See https://learn.microsoft.com/azure/cosmos-db/postgresql/resources-compute for more information.
  final pulumi.Input<int?>? coordinatorVCores,

  /// The data encryption properties of a cluster.
  final pulumi.Input<ServerGroupClusterDataEncryption?>? dataEncryption,

  /// The database name of the cluster. Only one database per cluster is supported.
  final pulumi.Input<String?>? databaseName,

  /// If cluster backup is stored in another Azure region in addition to the copy of the backup stored in the cluster's region. Enabled only at the time of cluster creation.
  final pulumi.Input<bool?>? enableGeoBackup,

  /// If high availability (HA) is enabled or not for the cluster.
  final pulumi.Input<bool?>? enableHa,

  /// If distributed tables are placed on coordinator or not. Should be set to 'true' on single node clusters. Requires shard rebalancing after value is changed.
  final pulumi.Input<bool?>? enableShardsOnCoordinator,

  /// Describes the identity of the cluster.
  final pulumi.Input<IdentityProperties?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Maintenance window of a cluster.
  final pulumi.Input<ServerGroupClusterMaintenanceWindow?>? maintenanceWindow,

  /// Worker node count of the cluster. When node count is 0, it represents a single node configuration with the ability to create distributed tables on that node. 2 or more worker nodes represent multi-node configuration. Node count value cannot be 1. Required for creation.
  final pulumi.Input<int?>? nodeCount,

  /// If public access is enabled on worker nodes.
  final pulumi.Input<bool?>? nodeEnablePublicIpAccess,

  /// The edition of a node server (default: MemoryOptimized).
  final pulumi.Input<String?>? nodeServerEdition,

  /// The storage in MB on each worker node. See https://learn.microsoft.com/azure/cosmos-db/postgresql/resources-compute for more information.
  final pulumi.Input<int?>? nodeStorageQuotaInMb,

  /// The compute in vCores on each worker node (max: 104). See https://learn.microsoft.com/azure/cosmos-db/postgresql/resources-compute for more information.
  final pulumi.Input<int?>? nodeVCores,

  /// Date and time in UTC (ISO8601 format) for cluster restore.
  final pulumi.Input<String?>? pointInTimeUTC,

  /// The major PostgreSQL version on all cluster servers.
  final pulumi.Input<String?>? postgresqlVersion,

  /// Preferred primary availability zone (AZ) for all cluster servers.
  final pulumi.Input<String?>? preferredPrimaryZone,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The Azure region of source cluster for read replica clusters.
  final pulumi.Input<String?>? sourceLocation,

  /// The resource id of source cluster for read replica clusters.
  final pulumi.Input<String?>? sourceResourceId,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorLoginPassword': ?administratorLoginPassword,
      'authConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ServerGroupClusterAuthConfig,
            Map<String, dynamic>
          >(authConfig, (value) => value.toMap()),
      'citusVersion': ?citusVersion,
      'clusterName': ?clusterName,
      'coordinatorEnablePublicIpAccess': ?coordinatorEnablePublicIpAccess,
      'coordinatorServerEdition': ?coordinatorServerEdition,
      'coordinatorStorageQuotaInMb': ?coordinatorStorageQuotaInMb,
      'coordinatorVCores': ?coordinatorVCores,
      'dataEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            ServerGroupClusterDataEncryption,
            Map<String, dynamic>
          >(dataEncryption, (value) => value.toMap()),
      'databaseName': ?databaseName,
      'enableGeoBackup': ?enableGeoBackup,
      'enableHa': ?enableHa,
      'enableShardsOnCoordinator': ?enableShardsOnCoordinator,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityProperties,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'maintenanceWindow':
          ?pulumi.Input.mapOptionalInputValue<
            ServerGroupClusterMaintenanceWindow,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
      'nodeCount': ?nodeCount,
      'nodeEnablePublicIpAccess': ?nodeEnablePublicIpAccess,
      'nodeServerEdition': ?nodeServerEdition,
      'nodeStorageQuotaInMb': ?nodeStorageQuotaInMb,
      'nodeVCores': ?nodeVCores,
      'pointInTimeUTC': ?pointInTimeUTC,
      'postgresqlVersion': ?postgresqlVersion,
      'preferredPrimaryZone': ?preferredPrimaryZone,
      'resourceGroupName': resourceGroupName,
      'sourceLocation': ?sourceLocation,
      'sourceResourceId': ?sourceResourceId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorLoginPassword: pulumi.decodeOptionalInput(
        map['administratorLoginPassword'],
        pulumi.decodeString,
      ),
      authConfig: pulumi.decodeOptionalObjectInput(
        map['authConfig'],
        ServerGroupClusterAuthConfig.fromMap,
      ),
      citusVersion: pulumi.decodeOptionalInput(
        map['citusVersion'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      coordinatorEnablePublicIpAccess: pulumi.decodeOptionalInput(
        map['coordinatorEnablePublicIpAccess'],
        pulumi.decodeBool,
      ),
      coordinatorServerEdition: pulumi.decodeOptionalInput(
        map['coordinatorServerEdition'],
        pulumi.decodeString,
      ),
      coordinatorStorageQuotaInMb: pulumi.decodeOptionalInput(
        map['coordinatorStorageQuotaInMb'],
        pulumi.decodeInt,
      ),
      coordinatorVCores: pulumi.decodeOptionalInput(
        map['coordinatorVCores'],
        pulumi.decodeInt,
      ),
      dataEncryption: pulumi.decodeOptionalObjectInput(
        map['dataEncryption'],
        ServerGroupClusterDataEncryption.fromMap,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      enableGeoBackup: pulumi.decodeOptionalInput(
        map['enableGeoBackup'],
        pulumi.decodeBool,
      ),
      enableHa: pulumi.decodeOptionalInput(map['enableHa'], pulumi.decodeBool),
      enableShardsOnCoordinator: pulumi.decodeOptionalInput(
        map['enableShardsOnCoordinator'],
        pulumi.decodeBool,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        IdentityProperties.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maintenanceWindow: pulumi.decodeOptionalObjectInput(
        map['maintenanceWindow'],
        ServerGroupClusterMaintenanceWindow.fromMap,
      ),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      nodeEnablePublicIpAccess: pulumi.decodeOptionalInput(
        map['nodeEnablePublicIpAccess'],
        pulumi.decodeBool,
      ),
      nodeServerEdition: pulumi.decodeOptionalInput(
        map['nodeServerEdition'],
        pulumi.decodeString,
      ),
      nodeStorageQuotaInMb: pulumi.decodeOptionalInput(
        map['nodeStorageQuotaInMb'],
        pulumi.decodeInt,
      ),
      nodeVCores: pulumi.decodeOptionalInput(
        map['nodeVCores'],
        pulumi.decodeInt,
      ),
      pointInTimeUTC: pulumi.decodeOptionalInput(
        map['pointInTimeUTC'],
        pulumi.decodeString,
      ),
      postgresqlVersion: pulumi.decodeOptionalInput(
        map['postgresqlVersion'],
        pulumi.decodeString,
      ),
      preferredPrimaryZone: pulumi.decodeOptionalInput(
        map['preferredPrimaryZone'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceLocation: pulumi.decodeOptionalInput(
        map['sourceLocation'],
        pulumi.decodeString,
      ),
      sourceResourceId: pulumi.decodeOptionalInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
