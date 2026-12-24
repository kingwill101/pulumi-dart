// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_cluster_backup_restore.dart';
import 'database_cluster_maintenance_window.dart';
import 'database_cluster_storage_autoscale.dart';

/// Input properties used for looking up and filtering DatabaseCluster resources.
class const DatabaseClusterState({
  final pulumi.Input<DatabaseClusterBackupRestore?>? backupRestore,

  /// The uniform resource name of the database cluster.
  final pulumi.Input<String?>? clusterUrn,

  /// Name of the cluster's default database.
  final pulumi.Input<String?>? database,

  /// Database engine used by the cluster (ex. `pg` for PostgreSQL, `mysql` for MySQL, `valkey` for Valkey, `mongodb` for MongoDB, or `kafka` for Kafka).
  final pulumi.Input<String?>? engine,

  /// A string specifying the eviction policy for a Valkey cluster. Valid values are: `noeviction`, `allkeysLru`, `allkeysRandom`, `volatileLru`, `volatileRandom`, or `volatileTtl`.
  final pulumi.Input<String?>? evictionPolicy,

  /// Database cluster's hostname.
  final pulumi.Input<String?>? host,

  /// Defines when the automatic maintenance should be performed for the database cluster.
  final pulumi.Input<List<DatabaseClusterMaintenanceWindow>?>?
  maintenanceWindows,

  /// A list of metrics endpoints for the database cluster, providing URLs to access Prometheus-compatible metrics.
  final pulumi.Input<List<String>?>? metricsEndpoints,

  /// The name of the database cluster.
  final pulumi.Input<String?>? name,

  /// Number of nodes that will be included in the cluster. For `kafka` clusters, this must be 3.
  final pulumi.Input<int?>? nodeCount,

  /// Password for the cluster's default user.
  final pulumi.Input<String?>? password,

  /// Network port that the database cluster is listening on.
  final pulumi.Input<int?>? port,

  /// Same as `host`, but only accessible from resources within the account and in the same region.
  final pulumi.Input<String?>? privateHost,

  /// The ID of the VPC where the database cluster will be located.
  final pulumi.Input<String?>? privateNetworkUuid,

  /// Same as `uri`, but only accessible from resources within the account and in the same region.
  final pulumi.Input<String?>? privateUri,

  /// The ID of the project that the database cluster is assigned to. If excluded when creating a new database cluster, it will be assigned to your default project.
  final pulumi.Input<String?>? projectId,

  /// DigitalOcean region where the cluster will reside.
  final pulumi.Input<dynamic>? region,

  /// Database Droplet size associated with the cluster (ex. `db-s-1vcpu-1gb`). See the DigitalOcean API for a [list of valid size slugs](https://docs.digitalocean.com/reference/api/digitalocean/#tag/Databases/operation/databases_list_options).
  final pulumi.Input<dynamic>? size,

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

  /// Name of the OpenSearch dashboard db.
  final pulumi.Input<String?>? uiDatabase,

  /// Hostname for the OpenSearch dashboard.
  final pulumi.Input<String?>? uiHost,

  /// Password for the OpenSearch dashboard's default user.
  final pulumi.Input<String?>? uiPassword,

  /// Network port that the OpenSearch dashboard is listening on.
  final pulumi.Input<int?>? uiPort,

  /// The full URI for connecting to the OpenSearch dashboard.
  final pulumi.Input<String?>? uiUri,

  /// Username for OpenSearch dashboard's default user.
  final pulumi.Input<String?>? uiUser,

  /// The full URI for connecting to the database cluster.
  final pulumi.Input<String?>? uri,

  /// Username for the cluster's default user.
  final pulumi.Input<String?>? user,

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
      'clusterUrn': ?clusterUrn,
      'database': ?database,
      'engine': ?engine,
      'evictionPolicy': ?evictionPolicy,
      'host': ?host,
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
      'metricsEndpoints': ?metricsEndpoints,
      'name': ?name,
      'nodeCount': ?nodeCount,
      'password': ?password,
      'port': ?port,
      'privateHost': ?privateHost,
      'privateNetworkUuid': ?privateNetworkUuid,
      'privateUri': ?privateUri,
      'projectId': ?projectId,
      'region': ?region,
      'size': ?size,
      'skipCredentials': ?skipCredentials,
      'sqlMode': ?sqlMode,
      'storageAutoscale':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseClusterStorageAutoscale,
            Map<String, dynamic>
          >(storageAutoscale, (value) => value.toMap()),
      'storageSizeMib': ?storageSizeMib,
      'tags': ?tags,
      'uiDatabase': ?uiDatabase,
      'uiHost': ?uiHost,
      'uiPassword': ?uiPassword,
      'uiPort': ?uiPort,
      'uiUri': ?uiUri,
      'uiUser': ?uiUser,
      'uri': ?uri,
      'user': ?user,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupRestore: pulumi.decodeOptionalObjectInput(
        map['backupRestore'],
        DatabaseClusterBackupRestore.fromMap,
      ),
      clusterUrn: pulumi.decodeOptionalInput(
        map['clusterUrn'],
        pulumi.decodeString,
      ),
      database: pulumi.decodeOptionalInput(
        map['database'],
        pulumi.decodeString,
      ),
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      evictionPolicy: pulumi.decodeOptionalInput(
        map['evictionPolicy'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      maintenanceWindows: pulumi.decodeOptionalInput(
        map['maintenanceWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          DatabaseClusterMaintenanceWindow.fromMap,
        ),
      ),
      metricsEndpoints: pulumi.decodeOptionalInput(
        map['metricsEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      privateHost: pulumi.decodeOptionalInput(
        map['privateHost'],
        pulumi.decodeString,
      ),
      privateNetworkUuid: pulumi.decodeOptionalInput(
        map['privateNetworkUuid'],
        pulumi.decodeString,
      ),
      privateUri: pulumi.decodeOptionalInput(
        map['privateUri'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], (value) => value),
      size: pulumi.decodeOptionalInput(map['size'], (value) => value),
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
      uiDatabase: pulumi.decodeOptionalInput(
        map['uiDatabase'],
        pulumi.decodeString,
      ),
      uiHost: pulumi.decodeOptionalInput(map['uiHost'], pulumi.decodeString),
      uiPassword: pulumi.decodeOptionalInput(
        map['uiPassword'],
        pulumi.decodeString,
      ),
      uiPort: pulumi.decodeOptionalInput(map['uiPort'], pulumi.decodeInt),
      uiUri: pulumi.decodeOptionalInput(map['uiUri'], pulumi.decodeString),
      uiUser: pulumi.decodeOptionalInput(map['uiUser'], pulumi.decodeString),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
