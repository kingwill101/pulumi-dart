// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'postgresql_cluster_maintenance_window.dart';
import 'postgresql_cluster_server.dart';

/// Input properties used for looking up and filtering PostgresqlCluster resources.
class const PostgresqlClusterState({
  /// The password of the administrator login. This is required when `sourceResourceId` is not set.
  final pulumi.Input<String?>? administratorLoginPassword,

  /// The citus extension version on the Azure Cosmos DB for PostgreSQL Cluster. Possible values are `8.3`, `9.0`, `9.1`, `9.2`, `9.3`, `9.4`, `9.5`, `10.0`, `10.1`, `10.2`, `11.0`, `11.1`, `11.2`, `11.3` and `12.1`.
  final pulumi.Input<String?>? citusVersion,

  /// Is public access enabled on coordinator? Defaults to `true`.
  final pulumi.Input<bool?>? coordinatorPublicIpAccessEnabled,

  /// The edition of the coordinator server. Possible values are `BurstableGeneralPurpose`, `BurstableMemoryOptimized`, `GeneralPurpose`, and `MemoryOptimized`. Defaults to `GeneralPurpose`.
  ///
  /// &gt; **Note:** When using `BurstableGeneralPurpose`, the minimum supported value for `coordinatorVcoreCount` is `2`. Setting `coordinatorVcoreCount = 1` with this edition will result in an error from the Azure API. See [Azure Cosmos DB for PostgreSQL compute documentation](https://learn.microsoft.com/azure/cosmos-db/postgresql/resources-compute) for more details.
  final pulumi.Input<String?>? coordinatorServerEdition,

  /// The coordinator storage allowed for the Azure Cosmos DB for PostgreSQL Cluster. Possible values are `32768`, `65536`, `131072`, `262144`, `524288`, `1048576`, `2097152`, `4194304`, `8388608`, `16777216`, and `33554432`.
  ///
  /// &gt; **Note:** More information on [the types of compute resources available for CosmosDB can be found in the product documentation](https://learn.microsoft.com/azure/cosmos-db/postgresql/resources-compute)
  final pulumi.Input<int?>? coordinatorStorageQuotaInMb,

  /// The coordinator vCore count for the Azure Cosmos DB for PostgreSQL Cluster. Possible values are `1`, `2`, `4`, `8`, `16`, `32`, `64` and `96`.
  final pulumi.Input<int?>? coordinatorVcoreCount,

  /// The earliest restore point time (ISO8601 format) for the Azure Cosmos DB for PostgreSQL Cluster.
  final pulumi.Input<String?>? earliestRestoreTime,

  /// Is high availability enabled for the Azure Cosmos DB for PostgreSQL cluster? Defaults to `false`.
  final pulumi.Input<bool?>? haEnabled,

  /// The Azure Region where the Azure Cosmos DB for PostgreSQL Cluster should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// A `maintenanceWindow` block as defined below.
  final pulumi.Input<PostgresqlClusterMaintenanceWindow?>? maintenanceWindow,

  /// The name which should be used for this Azure Cosmos DB for PostgreSQL Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The worker node count of the Azure Cosmos DB for PostgreSQL Cluster. Possible value is between `0` and `20` except `1`.
  final pulumi.Input<int?>? nodeCount,

  /// Is public access enabled on worker nodes. Defaults to `false`.
  final pulumi.Input<bool?>? nodePublicIpAccessEnabled,

  /// The edition of the node server. Possible values are `BurstableGeneralPurpose`, `BurstableMemoryOptimized`, `GeneralPurpose` and `MemoryOptimized`. Defaults to `MemoryOptimized`.
  final pulumi.Input<String?>? nodeServerEdition,

  /// The storage quota in MB on each worker node. Possible values are `32768`, `65536`, `131072`, `262144`, `524288`, `1048576`, `2097152`, `4194304`, `8388608` and `16777216`.
  final pulumi.Input<int?>? nodeStorageQuotaInMb,

  /// The vCores count on each worker node. Possible values are `1`, `2`, `4`, `8`, `16`, `32`, `64`, `96` and `104`.
  final pulumi.Input<int?>? nodeVcores,

  /// The date and time in UTC (ISO8601 format) for the Azure Cosmos DB for PostgreSQL cluster restore. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? pointInTimeInUtc,

  /// The preferred primary availability zone for the Azure Cosmos DB for PostgreSQL cluster.
  final pulumi.Input<String?>? preferredPrimaryZone,

  /// The name of the Resource Group where the Azure Cosmos DB for PostgreSQL Cluster should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `servers` block as defined below.
  final pulumi.Input<List<PostgresqlClusterServer>?>? servers,

  /// Is shards on coordinator enabled for the Azure Cosmos DB for PostgreSQL cluster.
  final pulumi.Input<bool?>? shardsOnCoordinatorEnabled,

  /// The Azure region of the source Azure Cosmos DB for PostgreSQL cluster for read replica clusters. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sourceLocation,

  /// The resource ID of the source Azure Cosmos DB for PostgreSQL cluster for read replica clusters. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sourceResourceId,

  /// The major PostgreSQL version on the Azure Cosmos DB for PostgreSQL cluster. Possible values are `11`, `12`, `13`, `14`, `15` and `16`.
  final pulumi.Input<String?>? sqlVersion,

  /// A mapping of tags which should be assigned to the Azure Cosmos DB for PostgreSQL Cluster.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorLoginPassword': ?administratorLoginPassword,
      'citusVersion': ?citusVersion,
      'coordinatorPublicIpAccessEnabled': ?coordinatorPublicIpAccessEnabled,
      'coordinatorServerEdition': ?coordinatorServerEdition,
      'coordinatorStorageQuotaInMb': ?coordinatorStorageQuotaInMb,
      'coordinatorVcoreCount': ?coordinatorVcoreCount,
      'earliestRestoreTime': ?earliestRestoreTime,
      'haEnabled': ?haEnabled,
      'location': ?location,
      'maintenanceWindow':
          ?pulumi.Input.mapOptionalInputValue<
            PostgresqlClusterMaintenanceWindow,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
      'name': ?name,
      'nodeCount': ?nodeCount,
      'nodePublicIpAccessEnabled': ?nodePublicIpAccessEnabled,
      'nodeServerEdition': ?nodeServerEdition,
      'nodeStorageQuotaInMb': ?nodeStorageQuotaInMb,
      'nodeVcores': ?nodeVcores,
      'pointInTimeInUtc': ?pointInTimeInUtc,
      'preferredPrimaryZone': ?preferredPrimaryZone,
      'resourceGroupName': ?resourceGroupName,
      'servers':
          ?pulumi.Input.mapOptionalInputValue<
            List<PostgresqlClusterServer>,
            List<Map<String, dynamic>>
          >(
            servers,
            (value) =>
                pulumi.Input.encodeList<
                  PostgresqlClusterServer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'shardsOnCoordinatorEnabled': ?shardsOnCoordinatorEnabled,
      'sourceLocation': ?sourceLocation,
      'sourceResourceId': ?sourceResourceId,
      'sqlVersion': ?sqlVersion,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorLoginPassword: pulumi.decodeOptionalInput(
        map['administratorLoginPassword'],
        pulumi.decodeString,
      ),
      citusVersion: pulumi.decodeOptionalInput(
        map['citusVersion'],
        pulumi.decodeString,
      ),
      coordinatorPublicIpAccessEnabled: pulumi.decodeOptionalInput(
        map['coordinatorPublicIpAccessEnabled'],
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
      coordinatorVcoreCount: pulumi.decodeOptionalInput(
        map['coordinatorVcoreCount'],
        pulumi.decodeInt,
      ),
      earliestRestoreTime: pulumi.decodeOptionalInput(
        map['earliestRestoreTime'],
        pulumi.decodeString,
      ),
      haEnabled: pulumi.decodeOptionalInput(
        map['haEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maintenanceWindow: pulumi.decodeOptionalObjectInput(
        map['maintenanceWindow'],
        PostgresqlClusterMaintenanceWindow.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      nodePublicIpAccessEnabled: pulumi.decodeOptionalInput(
        map['nodePublicIpAccessEnabled'],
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
      nodeVcores: pulumi.decodeOptionalInput(
        map['nodeVcores'],
        pulumi.decodeInt,
      ),
      pointInTimeInUtc: pulumi.decodeOptionalInput(
        map['pointInTimeInUtc'],
        pulumi.decodeString,
      ),
      preferredPrimaryZone: pulumi.decodeOptionalInput(
        map['preferredPrimaryZone'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      servers: pulumi.decodeOptionalInput(
        map['servers'],
        (value) =>
            pulumi.decodeObjectList(value, PostgresqlClusterServer.fromMap),
      ),
      shardsOnCoordinatorEnabled: pulumi.decodeOptionalInput(
        map['shardsOnCoordinatorEnabled'],
        pulumi.decodeBool,
      ),
      sourceLocation: pulumi.decodeOptionalInput(
        map['sourceLocation'],
        pulumi.decodeString,
      ),
      sourceResourceId: pulumi.decodeOptionalInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      sqlVersion: pulumi.decodeOptionalInput(
        map['sqlVersion'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
