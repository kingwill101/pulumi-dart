// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_database_cluster_maintenance_window.dart';
import 'get_database_cluster_storage_autoscale.dart';

/// Result data returned by getDatabaseCluster.
class const GetDatabaseClusterResult({
  /// Name of the cluster's default database.
  final String? database,

  /// Database engine used by the cluster (ex. `pg` for PostgreSQL).
  final String? engine,

  /// Database cluster's hostname.
  final String? host,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Defines when the automatic maintenance should be performed for the database cluster.
  final List<GetDatabaseClusterMaintenanceWindow>? maintenanceWindows,

  /// A list of metrics endpoints for the database cluster, providing URLs to access Prometheus-compatible metrics.
  final List<String>? metricsEndpoints,
  final String? name,

  /// Number of nodes that will be included in the cluster.
  final int? nodeCount,

  /// Password for the cluster's default user.
  final String? password,

  /// Network port that the database cluster is listening on.
  final int? port,

  /// Same as `host`, but only accessible from resources within the account and in the same region.
  final String? privateHost,

  /// The ID of the VPC where the database cluster is located.
  final String? privateNetworkUuid,

  /// Same as `uri`, but only accessible from resources within the account and in the same region.
  final String? privateUri,

  /// The ID of the project that the database cluster is assigned to.
  final String? projectId,

  /// DigitalOcean region where the cluster will reside.
  final String? region,

  /// Database droplet size associated with the cluster (ex. `db-s-1vcpu-1gb`).
  final String? size,

  /// Storage autoscaling configuration for the database cluster.
  final List<GetDatabaseClusterStorageAutoscale>? storageAutoscales,

  /// The disk size, in MiB, allocated to the cluster.
  final String? storageSizeMib,
  final List<String>? tags,

  /// Name of the OpenSearch dashboard db.
  final String? uiDatabase,

  /// Hostname for the OpenSearch dashboard.
  final String? uiHost,

  /// Password for the OpenSearch dashboard's default user.
  final String? uiPassword,

  /// Network port that the OpenSearch dashboard is listening on.
  final int? uiPort,

  /// The full URI for connecting to the OpenSearch dashboard.
  final String? uiUri,

  /// Username for OpenSearch dashboard's default user.
  final String? uiUser,

  /// The full URI for connecting to the database cluster.
  final String? uri,

  /// The uniform resource name of the database cluster.
  final String? urn,

  /// Username for the cluster's default user.
  final String? user,

  /// Engine version used by the cluster (ex. `11` for PostgreSQL 11).
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': ?database,
      'engine': ?engine,
      'host': ?host,
      'id': ?id,
      'maintenanceWindows': ?switch (maintenanceWindows) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDatabaseClusterMaintenanceWindow,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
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
      'storageAutoscales': ?switch (storageAutoscales) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDatabaseClusterStorageAutoscale,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'storageSizeMib': ?storageSizeMib,
      'tags': ?tags,
      'uiDatabase': ?uiDatabase,
      'uiHost': ?uiHost,
      'uiPassword': ?uiPassword,
      'uiPort': ?uiPort,
      'uiUri': ?uiUri,
      'uiUser': ?uiUser,
      'uri': ?uri,
      'urn': ?urn,
      'user': ?user,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeOptional(map['database'], pulumi.decodeString),
      engine: pulumi.decodeOptional(map['engine'], pulumi.decodeString),
      host: pulumi.decodeOptional(map['host'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      maintenanceWindows: pulumi.decodeOptional(
        map['maintenanceWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseClusterMaintenanceWindow.fromMap,
        ),
      ),
      metricsEndpoints: pulumi.decodeOptional(
        map['metricsEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeCount: pulumi.decodeOptional(map['nodeCount'], pulumi.decodeInt),
      password: pulumi.decodeOptional(map['password'], pulumi.decodeString),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      privateHost: pulumi.decodeOptional(
        map['privateHost'],
        pulumi.decodeString,
      ),
      privateNetworkUuid: pulumi.decodeOptional(
        map['privateNetworkUuid'],
        pulumi.decodeString,
      ),
      privateUri: pulumi.decodeOptional(map['privateUri'], pulumi.decodeString),
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeString),
      storageAutoscales: pulumi.decodeOptional(
        map['storageAutoscales'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseClusterStorageAutoscale.fromMap,
        ),
      ),
      storageSizeMib: pulumi.decodeOptional(
        map['storageSizeMib'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      uiDatabase: pulumi.decodeOptional(map['uiDatabase'], pulumi.decodeString),
      uiHost: pulumi.decodeOptional(map['uiHost'], pulumi.decodeString),
      uiPassword: pulumi.decodeOptional(map['uiPassword'], pulumi.decodeString),
      uiPort: pulumi.decodeOptional(map['uiPort'], pulumi.decodeInt),
      uiUri: pulumi.decodeOptional(map['uiUri'], pulumi.decodeString),
      uiUser: pulumi.decodeOptional(map['uiUser'], pulumi.decodeString),
      uri: pulumi.decodeOptional(map['uri'], pulumi.decodeString),
      urn: pulumi.decodeOptional(map['urn'], pulumi.decodeString),
      user: pulumi.decodeOptional(map['user'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
