// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_cluster_backup_restore.dart';
import 'database_cluster_maintenance_window.dart';
import 'database_cluster_storage_autoscale.dart';

/// {@template pulumi_index_database_cluster_database_cluster_args_doc}
/// The set of arguments for DatabaseCluster.
/// {@endtemplate}
/// {@macro pulumi_index_database_cluster_database_cluster_args_doc}
class const DatabaseClusterArgs({
  final pulumi.Input<DatabaseClusterBackupRestore?>? backupRestore,

  /// Database engine used by the cluster (ex. `pg` for PostgreSQL, `mysql` for MySQL, `valkey` for Valkey, `mongodb` for MongoDB, or `kafka` for Kafka).
  required final pulumi.Input<String> engine,

  /// A string specifying the eviction policy for a Valkey cluster. Valid values are: `noeviction`, `allkeysLru`, `allkeysRandom`, `volatileLru`, `volatileRandom`, or `volatileTtl`.
  final pulumi.Input<String?>? evictionPolicy,

  /// Defines when the automatic maintenance should be performed for the database cluster.
  final pulumi.Input<List<DatabaseClusterMaintenanceWindow>?>?
  maintenanceWindows,

  /// The name of the database cluster.
  final pulumi.Input<String?>? name,

  /// Number of nodes that will be included in the cluster. For `kafka` clusters, this must be 3.
  required final pulumi.Input<int> nodeCount,

  /// The ID of the VPC where the database cluster will be located.
  final pulumi.Input<String?>? privateNetworkUuid,

  /// The ID of the project that the database cluster is assigned to. If excluded when creating a new database cluster, it will be assigned to your default project.
  final pulumi.Input<String?>? projectId,

  /// DigitalOcean region where the cluster will reside.
  required final pulumi.Input<dynamic> region,

  /// Database Droplet size associated with the cluster (ex. `db-s-1vcpu-1gb`). See the DigitalOcean API for a [list of valid size slugs](https://docs.digitalocean.com/reference/api/digitalocean/#tag/Databases/operation/databases_list_options).
  required final pulumi.Input<dynamic> size,

  /// When true, passwords and connection URIs are not stored in state.
  final pulumi.Input<bool?>? skipCredentials,

  /// A comma separated string specifying the  SQL modes for a MySQL cluster.
  final pulumi.Input<String?>? sqlMode,

  /// Storage autoscaling configuration for the database cluster.
  final pulumi.Input<DatabaseClusterStorageAutoscale?>? storageAutoscale,

  /// Defines the disk size, in MiB, allocated to the cluster. This can be adjusted on MySQL and PostgreSQL clusters based on predefined ranges for each slug/droplet size.
  final pulumi.Input<String?>? storageSizeMib,

  /// A list of tag names to be applied to the database cluster.
  final pulumi.Input<List<String>?>? tags,

  /// Engine version used by the cluster (ex. `14` for PostgreSQL 14).
  /// When this value is changed, a call to the [Upgrade major Version for a Database](https://docs.digitalocean.com/reference/api/digitalocean/#tag/Databases/operation/databases_update_major_version) API operation is made with the new version.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupRestore':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseClusterBackupRestore,
            Map<String, dynamic>
          >(backupRestore, (value) => value.toMap()),
      'engine': engine,
      'evictionPolicy': ?evictionPolicy,
      'maintenanceWindows':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatabaseClusterMaintenanceWindow>,
            List<Map<String, dynamic>>
          >(
            maintenanceWindows,
            (value) =>
                pulumi.Input.encodeList<
                  DatabaseClusterMaintenanceWindow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'nodeCount': nodeCount,
      'privateNetworkUuid': ?privateNetworkUuid,
      'projectId': ?projectId,
      'region': region,
      'size': size,
      'skipCredentials': ?skipCredentials,
      'sqlMode': ?sqlMode,
      'storageAutoscale':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseClusterStorageAutoscale,
            Map<String, dynamic>
          >(storageAutoscale, (value) => value.toMap()),
      'storageSizeMib': ?storageSizeMib,
      'tags': ?tags,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupRestore: pulumi.decodeOptionalObjectInput(
        map['backupRestore'],
        DatabaseClusterBackupRestore.fromMap,
      ),
      engine: pulumi.decodeInput(map['engine'], pulumi.decodeString),
      evictionPolicy: pulumi.decodeOptionalInput(
        map['evictionPolicy'],
        pulumi.decodeString,
      ),
      maintenanceWindows: pulumi.decodeOptionalInput(
        map['maintenanceWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          DatabaseClusterMaintenanceWindow.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodeCount: pulumi.decodeInput(map['nodeCount'], pulumi.decodeInt),
      privateNetworkUuid: pulumi.decodeOptionalInput(
        map['privateNetworkUuid'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeInput(map['region'], (value) => value),
      size: pulumi.decodeInput(map['size'], (value) => value),
      skipCredentials: pulumi.decodeOptionalInput(
        map['skipCredentials'],
        pulumi.decodeBool,
      ),
      sqlMode: pulumi.decodeOptionalInput(map['sqlMode'], pulumi.decodeString),
      storageAutoscale: pulumi.decodeOptionalObjectInput(
        map['storageAutoscale'],
        DatabaseClusterStorageAutoscale.fromMap,
      ),
      storageSizeMib: pulumi.decodeOptionalInput(
        map['storageSizeMib'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
