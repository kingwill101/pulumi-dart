// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_master_user_secret.dart';

/// Result data returned by getCluster.
class const GetClusterResult({
  /// ARN of the cluster.
  final String? arn,

  /// Availability Zones of the RDS cluster.
  final List<String>? availabilityZones,

  /// Target backtrack window, in seconds.
  final int? backtrackWindow,

  /// Days to retain backups for.
  final int? backupRetentionPeriod,
  final String? clusterIdentifier,

  /// List of RDS Instances that are a part of this cluster.
  final List<String>? clusterMembers,

  /// RDS Cluster Resource ID.
  final String? clusterResourceId,

  /// Scalability mode of the cluster.
  final String? clusterScalabilityType,

  /// Mode of Database Insights that is enabled for the cluster.
  final String? databaseInsightsMode,

  /// Name for an automatically created database on cluster creation.
  final String? databaseName,

  /// Cluster parameter group associated with the cluster.
  final String? dbClusterParameterGroupName,

  /// DB subnet group associated with the cluster.
  final String? dbSubnetGroupName,

  /// System ID of the cluster.
  final String? dbSystemId,

  /// Whether the cluster has deletion protection enabled.
  final bool? deletionProtection,

  /// List of log types exported to CloudWatch Logs.
  final List<String>? enabledCloudwatchLogsExports,

  /// DNS address of the RDS instance.
  final String? endpoint,

  /// Database engine.
  final String? engine,

  /// Database engine mode.
  final String? engineMode,

  /// Database engine version.
  final String? engineVersion,

  /// Name of the final snapshot taken when the cluster is deleted.
  final String? finalSnapshotIdentifier,

  /// Route53 Hosted Zone ID of the endpoint.
  final String? hostedZoneId,

  /// Whether mapping of AWS Identity and Access Management (IAM) accounts to database accounts is enabled.
  final bool? iamDatabaseAuthenticationEnabled,

  /// IAM roles associated with the cluster.
  final List<String>? iamRoles,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Amazon Web Services KMS key identifier that is used to encrypt the secret.
  final String? kmsKeyId,

  /// Block that specifies the master user secret. Only available when `manageMasterUserPassword` is set to `true`. Documented below.
  final List<GetClusterMasterUserSecret>? masterUserSecrets,

  /// Master username for the database.
  final String? masterUsername,

  /// Interval, in seconds, between points when Enhanced Monitoring metrics are collected for the cluster.
  final int? monitoringInterval,

  /// ARN of the IAM role used by RDS to send Enhanced Monitoring metrics to CloudWatch Logs.
  final String? monitoringRoleArn,

  /// Network type of the cluster.
  final String? networkType,

  /// Port on which the DB accepts connections.
  final int? port,

  /// Daily time range during which automated backups are created.
  final String? preferredBackupWindow,

  /// Weekly time range during which system maintenance can occur.
  final String? preferredMaintenanceWindow,

  /// Read-only endpoint for the cluster, automatically load-balanced across replicas.
  final String? readerEndpoint,
  final String? region,

  /// ARN of the source DB cluster or DB instance if this DB cluster is created as a read replica.
  final String? replicationSourceIdentifier,

  /// Whether the DB cluster is encrypted.
  final bool? storageEncrypted,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,

  /// Order in which minor and major version upgrades are applied to the cluster.
  final String? upgradeRolloutOrder,

  /// VPC security groups the cluster belongs to.
  final List<String>? vpcSecurityGroupIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'availabilityZones': ?availabilityZones,
      'backtrackWindow': ?backtrackWindow,
      'backupRetentionPeriod': ?backupRetentionPeriod,
      'clusterIdentifier': ?clusterIdentifier,
      'clusterMembers': ?clusterMembers,
      'clusterResourceId': ?clusterResourceId,
      'clusterScalabilityType': ?clusterScalabilityType,
      'databaseInsightsMode': ?databaseInsightsMode,
      'databaseName': ?databaseName,
      'dbClusterParameterGroupName': ?dbClusterParameterGroupName,
      'dbSubnetGroupName': ?dbSubnetGroupName,
      'dbSystemId': ?dbSystemId,
      'deletionProtection': ?deletionProtection,
      'enabledCloudwatchLogsExports': ?enabledCloudwatchLogsExports,
      'endpoint': ?endpoint,
      'engine': ?engine,
      'engineMode': ?engineMode,
      'engineVersion': ?engineVersion,
      'finalSnapshotIdentifier': ?finalSnapshotIdentifier,
      'hostedZoneId': ?hostedZoneId,
      'iamDatabaseAuthenticationEnabled': ?iamDatabaseAuthenticationEnabled,
      'iamRoles': ?iamRoles,
      'id': ?id,
      'kmsKeyId': ?kmsKeyId,
      'masterUserSecrets': ?switch (masterUserSecrets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterMasterUserSecret,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'masterUsername': ?masterUsername,
      'monitoringInterval': ?monitoringInterval,
      'monitoringRoleArn': ?monitoringRoleArn,
      'networkType': ?networkType,
      'port': ?port,
      'preferredBackupWindow': ?preferredBackupWindow,
      'preferredMaintenanceWindow': ?preferredMaintenanceWindow,
      'readerEndpoint': ?readerEndpoint,
      'region': ?region,
      'replicationSourceIdentifier': ?replicationSourceIdentifier,
      'storageEncrypted': ?storageEncrypted,
      'tags': ?tags,
      'upgradeRolloutOrder': ?upgradeRolloutOrder,
      'vpcSecurityGroupIds': ?vpcSecurityGroupIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      availabilityZones: pulumi.decodeOptional(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      backtrackWindow: pulumi.decodeOptional(
        map['backtrackWindow'],
        pulumi.decodeInt,
      ),
      backupRetentionPeriod: pulumi.decodeOptional(
        map['backupRetentionPeriod'],
        pulumi.decodeInt,
      ),
      clusterIdentifier: pulumi.decodeOptional(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      clusterMembers: pulumi.decodeOptional(
        map['clusterMembers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clusterResourceId: pulumi.decodeOptional(
        map['clusterResourceId'],
        pulumi.decodeString,
      ),
      clusterScalabilityType: pulumi.decodeOptional(
        map['clusterScalabilityType'],
        pulumi.decodeString,
      ),
      databaseInsightsMode: pulumi.decodeOptional(
        map['databaseInsightsMode'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptional(
        map['databaseName'],
        pulumi.decodeString,
      ),
      dbClusterParameterGroupName: pulumi.decodeOptional(
        map['dbClusterParameterGroupName'],
        pulumi.decodeString,
      ),
      dbSubnetGroupName: pulumi.decodeOptional(
        map['dbSubnetGroupName'],
        pulumi.decodeString,
      ),
      dbSystemId: pulumi.decodeOptional(map['dbSystemId'], pulumi.decodeString),
      deletionProtection: pulumi.decodeOptional(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      enabledCloudwatchLogsExports: pulumi.decodeOptional(
        map['enabledCloudwatchLogsExports'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      engine: pulumi.decodeOptional(map['engine'], pulumi.decodeString),
      engineMode: pulumi.decodeOptional(map['engineMode'], pulumi.decodeString),
      engineVersion: pulumi.decodeOptional(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      finalSnapshotIdentifier: pulumi.decodeOptional(
        map['finalSnapshotIdentifier'],
        pulumi.decodeString,
      ),
      hostedZoneId: pulumi.decodeOptional(
        map['hostedZoneId'],
        pulumi.decodeString,
      ),
      iamDatabaseAuthenticationEnabled: pulumi.decodeOptional(
        map['iamDatabaseAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      iamRoles: pulumi.decodeOptional(
        map['iamRoles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      masterUserSecrets: pulumi.decodeOptional(
        map['masterUserSecrets'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterMasterUserSecret.fromMap),
      ),
      masterUsername: pulumi.decodeOptional(
        map['masterUsername'],
        pulumi.decodeString,
      ),
      monitoringInterval: pulumi.decodeOptional(
        map['monitoringInterval'],
        pulumi.decodeInt,
      ),
      monitoringRoleArn: pulumi.decodeOptional(
        map['monitoringRoleArn'],
        pulumi.decodeString,
      ),
      networkType: pulumi.decodeOptional(
        map['networkType'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      preferredBackupWindow: pulumi.decodeOptional(
        map['preferredBackupWindow'],
        pulumi.decodeString,
      ),
      preferredMaintenanceWindow: pulumi.decodeOptional(
        map['preferredMaintenanceWindow'],
        pulumi.decodeString,
      ),
      readerEndpoint: pulumi.decodeOptional(
        map['readerEndpoint'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      replicationSourceIdentifier: pulumi.decodeOptional(
        map['replicationSourceIdentifier'],
        pulumi.decodeString,
      ),
      storageEncrypted: pulumi.decodeOptional(
        map['storageEncrypted'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      upgradeRolloutOrder: pulumi.decodeOptional(
        map['upgradeRolloutOrder'],
        pulumi.decodeString,
      ),
      vpcSecurityGroupIds: pulumi.decodeOptional(
        map['vpcSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
