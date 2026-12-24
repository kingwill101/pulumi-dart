// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automated_backup_policy_response_alloydb_v1alpha.dart';
import 'backup_source_response_alloydb_v1alpha.dart';
import 'continuous_backup_config_response_alloydb_v1alpha.dart';
import 'continuous_backup_info_response_alloydb_v1alpha.dart';
import 'encryption_config_response_alloydb_v1alpha.dart';
import 'encryption_info_response_alloydb_v1alpha.dart';
import 'migration_source_response_alloydb_v1alpha.dart';
import 'network_config_response_alloydb_v1alpha.dart';
import 'primary_config_response_alloydb_v1alpha.dart';
import 'psc_config_response.dart';
import 'secondary_config_response_alloydb_v1alpha.dart';
import 'ssl_config_response_alloydb_v1alpha.dart';
import 'user_password_response_alloydb_v1alpha.dart';

/// Result data returned by getCluster.
class const GetClusterAlloydbV1alphaResult({
  /// Annotations to allow client tools to store small amount of arbitrary data. This is distinct from labels. https://google.aip.dev/128
  final Map<String, String>? annotations,

  /// The automated backup policy for this cluster. If no policy is provided then the default policy will be used. If backups are supported for the cluster, the default policy takes one backup a day, has a backup window of 1 hour, and retains backups for 14 days. For more information on the defaults, consult the documentation for the message type.
  final AutomatedBackupPolicyResponseAlloydbV1alpha? automatedBackupPolicy,

  /// Cluster created from backup.
  final BackupSourceResponseAlloydbV1alpha? backupSource,

  /// The type of the cluster. This is an output-only field and it's populated at the Cluster creation time or the Cluster promotion time. The cluster type is determined by which RPC was used to create the cluster (i.e. `CreateCluster` vs. `CreateSecondaryCluster`
  final String? clusterType,

  /// Optional. Continuous backup configuration for this cluster.
  final ContinuousBackupConfigResponseAlloydbV1alpha? continuousBackupConfig,

  /// Continuous backup properties for this cluster.
  final ContinuousBackupInfoResponseAlloydbV1alpha? continuousBackupInfo,

  /// Create time stamp
  final String? createTime,

  /// Optional. The database engine major version. This is an optional field and it is populated at the Cluster creation time. If a database version is not supplied at cluster creation time, then a default database version will be used.
  final String? databaseVersion,

  /// Delete time stamp
  final String? deleteTime,

  /// User-settable and human-readable display name for the Cluster.
  final String? displayName,

  /// Optional. The encryption config can be specified to encrypt the data disks and other persistent data resources of a cluster with a customer-managed encryption key (CMEK). When this field is not specified, the cluster will then use default encryption scheme to protect the user data.
  final EncryptionConfigResponseAlloydbV1alpha? encryptionConfig,

  /// The encryption information for the cluster.
  final EncryptionInfoResponseAlloydbV1alpha? encryptionInfo,

  /// For Resource freshness validation (https://google.aip.dev/154)
  final String? etag,

  /// Input only. Initial user to setup during cluster creation. Required. If used in `RestoreCluster` this is ignored.
  final UserPasswordResponseAlloydbV1alpha? initialUser,

  /// Labels as key value pairs
  final Map<String, String>? labels,

  /// Cluster created via DMS migration.
  final MigrationSourceResponseAlloydbV1alpha? migrationSource,

  /// The name of the cluster resource with the format: * projects/{project}/locations/{region}/clusters/{cluster_id} where the cluster ID segment should satisfy the regex expression `[a-z0-9-]+`. For more details see https://google.aip.dev/122. The prefix of the cluster resource name is the name of the parent resource: * projects/{project}/locations/{region}
  final String? name,

  /// The resource link for the VPC network in which cluster resources are created and from which they are accessible via Private IP. The network must belong to the same project as the cluster. It is specified in the form: "projects/{project}/global/networks/{network_id}". This is required to create a cluster. Deprecated, use network_config.network instead.
  final String? network,
  final NetworkConfigResponseAlloydbV1alpha? networkConfig,

  /// Cross Region replication config specific to PRIMARY cluster.
  final PrimaryConfigResponseAlloydbV1alpha? primaryConfig,

  /// Optional. The configuration for Private Service Connect (PSC) for the cluster.
  final PscConfigResponse? pscConfig,

  /// Reconciling (https://google.aip.dev/128#reconciliation). Set to true if the current state of Cluster does not match the user's intended state, and the service is actively updating the resource to reconcile them. This can happen due to user-triggered updates or system actions like failover or maintenance.
  final bool? reconciling,

  /// Reserved for future use.
  final bool? satisfiesPzs,

  /// Cross Region replication config specific to SECONDARY cluster.
  final SecondaryConfigResponseAlloydbV1alpha? secondaryConfig,

  /// SSL configuration for this AlloyDB cluster.
  final SslConfigResponseAlloydbV1alpha? sslConfig,

  /// The current serving state of the cluster.
  final String? state,

  /// The system-generated UID of the resource. The UID is assigned when the resource is created, and it is retained until it is deleted.
  final String? uid,

  /// Update time stamp
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'automatedBackupPolicy': ?automatedBackupPolicy?.toMap(),
      'backupSource': ?backupSource?.toMap(),
      'clusterType': ?clusterType,
      'continuousBackupConfig': ?continuousBackupConfig?.toMap(),
      'continuousBackupInfo': ?continuousBackupInfo?.toMap(),
      'createTime': ?createTime,
      'databaseVersion': ?databaseVersion,
      'deleteTime': ?deleteTime,
      'displayName': ?displayName,
      'encryptionConfig': ?encryptionConfig?.toMap(),
      'encryptionInfo': ?encryptionInfo?.toMap(),
      'etag': ?etag,
      'initialUser': ?initialUser?.toMap(),
      'labels': ?labels,
      'migrationSource': ?migrationSource?.toMap(),
      'name': ?name,
      'network': ?network,
      'networkConfig': ?networkConfig?.toMap(),
      'primaryConfig': ?primaryConfig?.toMap(),
      'pscConfig': ?pscConfig?.toMap(),
      'reconciling': ?reconciling,
      'satisfiesPzs': ?satisfiesPzs,
      'secondaryConfig': ?secondaryConfig?.toMap(),
      'sslConfig': ?sslConfig?.toMap(),
      'state': ?state,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      automatedBackupPolicy: pulumi.decodeNullableObject(
        map['automatedBackupPolicy'],
        AutomatedBackupPolicyResponseAlloydbV1alpha.fromMap,
      ),
      backupSource: pulumi.decodeNullableObject(
        map['backupSource'],
        BackupSourceResponseAlloydbV1alpha.fromMap,
      ),
      clusterType: pulumi.decodeOptional(
        map['clusterType'],
        pulumi.decodeString,
      ),
      continuousBackupConfig: pulumi.decodeNullableObject(
        map['continuousBackupConfig'],
        ContinuousBackupConfigResponseAlloydbV1alpha.fromMap,
      ),
      continuousBackupInfo: pulumi.decodeNullableObject(
        map['continuousBackupInfo'],
        ContinuousBackupInfoResponseAlloydbV1alpha.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      databaseVersion: pulumi.decodeOptional(
        map['databaseVersion'],
        pulumi.decodeString,
      ),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      encryptionConfig: pulumi.decodeNullableObject(
        map['encryptionConfig'],
        EncryptionConfigResponseAlloydbV1alpha.fromMap,
      ),
      encryptionInfo: pulumi.decodeNullableObject(
        map['encryptionInfo'],
        EncryptionInfoResponseAlloydbV1alpha.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      initialUser: pulumi.decodeNullableObject(
        map['initialUser'],
        UserPasswordResponseAlloydbV1alpha.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      migrationSource: pulumi.decodeNullableObject(
        map['migrationSource'],
        MigrationSourceResponseAlloydbV1alpha.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      networkConfig: pulumi.decodeNullableObject(
        map['networkConfig'],
        NetworkConfigResponseAlloydbV1alpha.fromMap,
      ),
      primaryConfig: pulumi.decodeNullableObject(
        map['primaryConfig'],
        PrimaryConfigResponseAlloydbV1alpha.fromMap,
      ),
      pscConfig: pulumi.decodeNullableObject(
        map['pscConfig'],
        PscConfigResponse.fromMap,
      ),
      reconciling: pulumi.decodeOptional(map['reconciling'], pulumi.decodeBool),
      satisfiesPzs: pulumi.decodeOptional(
        map['satisfiesPzs'],
        pulumi.decodeBool,
      ),
      secondaryConfig: pulumi.decodeNullableObject(
        map['secondaryConfig'],
        SecondaryConfigResponseAlloydbV1alpha.fromMap,
      ),
      sslConfig: pulumi.decodeNullableObject(
        map['sslConfig'],
        SslConfigResponseAlloydbV1alpha.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
