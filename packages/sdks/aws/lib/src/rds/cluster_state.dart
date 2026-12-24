// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_master_user_secret.dart';
import 'cluster_restore_to_point_in_time.dart';
import 'cluster_s3_import.dart';
import 'cluster_scaling_configuration.dart';
import 'cluster_serverlessv2_scaling_configuration.dart';

/// Input properties used for looking up and filtering Cluster resources.
class const ClusterState({
  /// Amount of storage in gibibytes (GiB) to allocate to each DB instance in the Multi-AZ DB cluster.
  final pulumi.Input<int?>? allocatedStorage,

  /// Enable to allow major engine version upgrades when changing engine versions. Defaults to `false`.
  final pulumi.Input<bool?>? allowMajorVersionUpgrade,

  /// Whether any cluster modifications are applied immediately, or during the next maintenance window. Default is `false`. See [Amazon RDS Documentation for more information.](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Overview.DBInstance.Modifying.html)
  final pulumi.Input<bool?>? applyImmediately,

  /// ARN of cluster
  final pulumi.Input<String?>? arn,

  /// Whether to apply minor engine upgrades automatically to the DB cluster during the maintenance window. Defaults to `true`.
  final pulumi.Input<bool?>? autoMinorVersionUpgrade,

  /// List of EC2 Availability Zones for the DB cluster storage where DB cluster instances can be created. RDS automatically assigns 3 AZs if less than 3 AZs are configured, which will show as a difference requiring resource recreation next pulumi up. We recommend specifying 3 AZs or using the `lifecycle` configuration block `ignoreChanges` argument if necessary. A maximum of 3 AZs can be configured. **Note:** [Multi-AZ DB clusters](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/multi-az-db-clusters-concepts.html) require exactly 3 Availability Zones in the DB subnet group. Aurora DB clusters can operate with fewer AZs, but RDS will still automatically assign 3 AZs as described above. **Note:** Do not set `availabilityZones` to the output of a data source such as `aws.getAvailabilityZones`, as this may be subject to change (for example, when a new AZ is added to a Region). Changing `availabilityZones` forces a replacement, which will destroy and recreate the cluster. Always use an explicit, static list of AZs.
  final pulumi.Input<List<String>?>? availabilityZones,

  /// Target backtrack window, in seconds. Only available for `aurora` and `aurora-mysql` engines currently. To disable backtracking, set this value to `0`. Defaults to `0`. Must be between `0` and `259200` (72 hours)
  final pulumi.Input<int?>? backtrackWindow,

  /// Days to retain backups for. Default `1`
  final pulumi.Input<int?>? backupRetentionPeriod,

  /// CA certificate identifier to use for the DB cluster's server certificate.
  final pulumi.Input<String?>? caCertificateIdentifier,

  /// Expiration date of the DB instance’s server certificate
  final pulumi.Input<String?>? caCertificateValidTill,

  /// Cluster identifier. If omitted, this provider will assign a random, unique identifier.
  final pulumi.Input<String?>? clusterIdentifier,

  /// Creates a unique cluster identifier beginning with the specified prefix. Conflicts with `clusterIdentifier`.
  final pulumi.Input<String?>? clusterIdentifierPrefix,

  /// List of RDS Instances that are a part of this cluster
  final pulumi.Input<List<String>?>? clusterMembers,

  /// RDS Cluster Resource ID
  final pulumi.Input<String?>? clusterResourceId,

  /// Scalability mode of the Aurora DB cluster. When set to `limitless`, the cluster operates as an Aurora Limitless Database. When set to `standard` (the default), the cluster uses normal DB instance creation. Valid values: `limitless`, `standard`.
  final pulumi.Input<String?>? clusterScalabilityType,

  /// Copy all Cluster `tags` to snapshots. Default is `false`.
  final pulumi.Input<bool?>? copyTagsToSnapshot,

  /// Mode of Database Insights to enable for the DB cluster. Valid values: `standard`, `advanced`.
  final pulumi.Input<String?>? databaseInsightsMode,

  /// Name for an automatically created database on cluster creation. There are different naming restrictions per database engine: [RDS Naming Constraints](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_Limits.html#RDS_Limits.Constraints)
  final pulumi.Input<String?>? databaseName,

  /// Compute and memory capacity of each DB instance in the Multi-AZ DB cluster, for example `db.m6g.xlarge`. Not all DB instance classes are available in all AWS Regions, or for all database engines. For the full list of DB instance classes and availability for your engine, see [DB instance class](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.DBInstanceClass.html) in the Amazon RDS User Guide.
  final pulumi.Input<String?>? dbClusterInstanceClass,

  /// Cluster parameter group to associate with the cluster.
  final pulumi.Input<String?>? dbClusterParameterGroupName,

  /// Instance parameter group to associate with all instances of the DB cluster. The `dbInstanceParameterGroupName` parameter is only valid in combination with the `allowMajorVersionUpgrade` parameter.
  final pulumi.Input<String?>? dbInstanceParameterGroupName,

  /// DB subnet group to associate with this DB cluster. **NOTE:** This must match the `dbSubnetGroupName` specified on every `aws.rds.ClusterInstance` in the cluster.
  final pulumi.Input<String?>? dbSubnetGroupName,

  /// For use with RDS Custom.
  final pulumi.Input<String?>? dbSystemId,

  /// Whether to remove automated backups immediately after the DB cluster is deleted. Default is `true`.
  final pulumi.Input<bool?>? deleteAutomatedBackups,

  /// If the DB cluster should have deletion protection enabled. The database can't be deleted when this value is set to `true`. The default is `false`.
  final pulumi.Input<bool?>? deletionProtection,

  /// ID of the Directory Service Active Directory domain to create the cluster in.
  final pulumi.Input<String?>? domain,

  /// Name of the IAM role to be used when making API calls to the Directory Service.
  final pulumi.Input<String?>? domainIamRoleName,

  /// Whether cluster should forward writes to an associated global cluster. Applied to secondary clusters to enable them to forward writes to an `aws.rds.GlobalCluster`'s primary cluster. See the [User Guide for Aurora](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/aurora-global-database-write-forwarding.html) for more information.
  final pulumi.Input<bool?>? enableGlobalWriteForwarding,

  /// Enable HTTP endpoint (data API). Only valid for some combinations of `engineMode`, `engine` and `engineVersion` and only available in some regions. See the [Region and version availability](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/data-api.html#data-api.regions) section of the documentation. This option also does not work with any of these options specified: `snapshotIdentifier`, `replicationSourceIdentifier`, `s3Import`.
  final pulumi.Input<bool?>? enableHttpEndpoint,

  /// Whether read replicas can forward write operations to the writer DB instance in the DB cluster. By default, write operations aren't allowed on reader DB instances. See the [User Guide for Aurora](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/aurora-mysql-write-forwarding.html) for more information. **NOTE:** Local write forwarding requires Aurora MySQL version 3.04 or higher.
  final pulumi.Input<bool?>? enableLocalWriteForwarding,

  /// Set of log types to export to CloudWatch. If omitted, no logs will be exported. The following log types are supported: `audit`, `error`, `general`, `iam-db-auth-error`, `instance`, `postgresql` (PostgreSQL), `slowquery`.
  final pulumi.Input<List<String>?>? enabledCloudwatchLogsExports,

  /// DNS address of the RDS instance
  final pulumi.Input<String?>? endpoint,

  /// Name of the database engine to be used for this DB cluster. Valid Values: `aurora-mysql`, `aurora-postgresql`, `mysql`, `postgres`. (Note that `mysql` and `postgres` are Multi-AZ RDS clusters).
  final pulumi.Input<dynamic>? engine,

  /// Life cycle type for this DB instance. This setting is valid for cluster types Aurora DB clusters and Multi-AZ DB clusters. Valid values are `open-source-rds-extended-support`, `open-source-rds-extended-support-disabled`. Default value is `open-source-rds-extended-support`. [Using Amazon RDS Extended Support]: https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/extended-support.html
  final pulumi.Input<String?>? engineLifecycleSupport,

  /// Database engine mode. Valid values: `global` (only valid for Aurora MySQL 1.21 and earlier), `parallelquery`, `provisioned`, `serverless`. Defaults to: `provisioned`. Specify an empty value (`""`) for no engine mode. See the [RDS User Guide](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/aurora-serverless.html) for limitations when using `serverless`.
  final pulumi.Input<dynamic>? engineMode,

  /// Database engine version. Updating this argument results in an outage. See the [Aurora MySQL](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/AuroraMySQL.Updates.html) and [Aurora Postgres](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/AuroraPostgreSQL.Updates.html) documentation for your configured engine to determine this value, or by running `aws rds describe-db-engine-versions`. For example with Aurora MySQL 2, a potential value for this argument is `5.7.mysql_aurora.2.03.2`. The value can contain a partial version where supported by the API. The actual engine version used is returned in the attribute `engineVersionActual`, see Attribute Reference below.
  final pulumi.Input<String?>? engineVersion,

  /// Running version of the database.
  final pulumi.Input<String?>? engineVersionActual,

  /// Name of your final DB snapshot when this DB cluster is deleted. If omitted, no final snapshot will be made.
  final pulumi.Input<String?>? finalSnapshotIdentifier,

  /// Global cluster identifier specified on `aws.rds.GlobalCluster`.
  final pulumi.Input<String?>? globalClusterIdentifier,

  /// Route53 Hosted Zone ID of the endpoint
  final pulumi.Input<String?>? hostedZoneId,

  /// Whether mappings of AWS Identity and Access Management (IAM) accounts to database accounts is enabled. Please see [AWS Documentation](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/UsingWithRDS.IAMDBAuth.html) for availability and limitations.
  final pulumi.Input<bool?>? iamDatabaseAuthenticationEnabled,

  /// List of ARNs for the IAM roles to associate to the RDS Cluster.
  final pulumi.Input<List<String>?>? iamRoles,

  /// Amount of Provisioned IOPS (input/output operations per second) to be initially allocated for each DB instance in the Multi-AZ DB cluster. For information about valid Iops values, see [Amazon RDS Provisioned IOPS storage to improve performance](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_Storage.html#USER_PIOPS) in the Amazon RDS User Guide. (This setting is required to create a Multi-AZ DB cluster). Must be a multiple between .5 and 50 of the storage amount for the DB cluster.
  final pulumi.Input<int?>? iops,

  /// ARN for the KMS encryption key. When specifying `kmsKeyId`, `storageEncrypted` needs to be set to true.
  final pulumi.Input<String?>? kmsKeyId,

  /// Set to true to allow RDS to manage the master user password in Secrets Manager. Cannot be set if `masterPassword` is provided.
  final pulumi.Input<bool?>? manageMasterUserPassword,

  /// Password for the master DB user. Note that this may show up in logs, and it will be stored in the state file. Please refer to the [RDS Naming Constraints](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_Limits.html#RDS_Limits.Constraints). Cannot be set if `manageMasterUserPassword` is set to `true`.
  final pulumi.Input<String?>? masterPassword,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Password for the master DB user. Note that this may show up in logs. Please refer to the [RDS Naming Constraints](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_Limits.html#RDS_Limits.Constraints). Cannot be set if `manageMasterUserPassword` is set to `true`. If set, requires `masterPasswordWoVersion` to be set.
  final pulumi.Input<String?>? masterPasswordWo,

  /// Required when `masterPasswordWo` is set. Changing this value triggers an update to `masterPasswordWo`.
  final pulumi.Input<int?>? masterPasswordWoVersion,

  /// Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias name for the KMS key. To use a KMS key in a different Amazon Web Services account, specify the key ARN or alias ARN. If not specified, the default KMS key for your Amazon Web Services account is used.
  final pulumi.Input<String?>? masterUserSecretKmsKeyId,

  /// Block that specifies the master user secret. Only available when `manageMasterUserPassword` is set to true. Documented below.
  final pulumi.Input<List<ClusterMasterUserSecret>?>? masterUserSecrets,

  /// Username for the master DB user. Required unless a `snapshotIdentifier` or `replicationSourceIdentifier` is provided or unless a `globalClusterIdentifier` is provided when the cluster is the "secondary" cluster of a global database. Please refer to the [RDS Naming Constraints](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_Limits.html#RDS_Limits.Constraints). This argument does not support in-place updates and cannot be changed during a restore from snapshot.
  final pulumi.Input<String?>? masterUsername,

  /// Interval, in seconds, between points when Enhanced Monitoring metrics are collected for the DB cluster. To turn off collecting Enhanced Monitoring metrics, specify 0. The default is 0. Valid Values: 0, 1, 5, 10, 15, 30, 60.
  final pulumi.Input<int?>? monitoringInterval,

  /// ARN for the IAM role that permits RDS to send enhanced monitoring metrics to CloudWatch Logs. You can find more information on the [AWS Documentation](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Monitoring.html#USER_Monitoring.OS.IAMRole.html) what IAM permissions are needed to allow Enhanced Monitoring for RDS Clusters.
  final pulumi.Input<String?>? monitoringRoleArn,

  /// Network type of the cluster. Valid values: `IPV4`, `DUAL`.
  final pulumi.Input<String?>? networkType,

  /// Enables Performance Insights.
  final pulumi.Input<bool?>? performanceInsightsEnabled,

  /// KMS Key ID to encrypt Performance Insights data. If not specified, the default RDS KMS key will be used (`aws/rds`).
  final pulumi.Input<String?>? performanceInsightsKmsKeyId,

  /// Amount of time to retain performance insights data for. Defaults to 7 days if Performance Insights are enabled. Valid values are `7`, `month * 31` (where month is a number of months from 1-23), and `731`. See [here](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_PerfInsights.Overview.cost.html) for more information on retention periods.
  final pulumi.Input<int?>? performanceInsightsRetentionPeriod,

  /// Port on which the DB accepts connections.
  final pulumi.Input<int?>? port,

  /// Daily time range during which automated backups are created if automated backups are enabled using the BackupRetentionPeriod parameter.Time in UTC. Default: A 30-minute window selected at random from an 8-hour block of time per region, e.g. `04:00-09:00`.
  final pulumi.Input<String?>? preferredBackupWindow,

  /// Weekly time range during which system maintenance can occur, in (UTC) e.g., `wed:04:00-wed:04:30`
  final pulumi.Input<String?>? preferredMaintenanceWindow,

  /// Whether the DB cluster is publicly accessible. Valid only for Multi-AZ DB clusters. If not specified, defaults to `true` when `dbSubnetGroupName` is not set or is `default`, and `false` otherwise. If `true`, the VPC of the DB subnet group must have an internet gateway attached. Cannot be used with `s3Import`.
  final pulumi.Input<bool?>? publiclyAccessible,

  /// Read-only endpoint for the Aurora cluster, automatically load-balanced across replicas
  final pulumi.Input<String?>? readerEndpoint,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of a source DB cluster or DB instance if this DB cluster is to be created as a Read Replica. **Note:** Removing this attribute after creation will promote the read replica to a standalone cluster. If DB Cluster is part of a Global Cluster, use the `ignoreChanges` resource option to prevent Pulumi from showing differences for this argument instead of configuring this value.
  final pulumi.Input<String?>? replicationSourceIdentifier,

  /// Nested attribute for [point in time restore](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/aurora-pitr.html). More details below.
  final pulumi.Input<ClusterRestoreToPointInTime?>? restoreToPointInTime,
  final pulumi.Input<ClusterS3Import?>? s3Import,

  /// Nested attribute with scaling properties. Only valid when `engineMode` is set to `serverless`. More details below.
  final pulumi.Input<ClusterScalingConfiguration?>? scalingConfiguration,

  /// Nested attribute with scaling properties for ServerlessV2. Only valid when `engineMode` is set to `provisioned`. More details below.
  final pulumi.Input<ClusterServerlessv2ScalingConfiguration?>?
  serverlessv2ScalingConfiguration,

  /// Whether a final DB snapshot is created before the DB cluster is deleted. If true is specified, no DB snapshot is created. If false is specified, a DB snapshot is created before the DB cluster is deleted, using the value from `finalSnapshotIdentifier`. Default is `false`.
  final pulumi.Input<bool?>? skipFinalSnapshot,

  /// Whether to create this cluster from a snapshot. You can use either the name or ARN when specifying a DB cluster snapshot, or the ARN when specifying a DB snapshot. Conflicts with `globalClusterIdentifier`. Clusters cannot be restored from snapshot **and** joined to an existing global cluster in a single operation. See the [AWS documentation](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/aurora-global-database-getting-started.html#aurora-global-database.use-snapshot) or the Global Cluster Restored From Snapshot example for instructions on building a global cluster starting with a snapshot.
  final pulumi.Input<String?>? snapshotIdentifier,

  /// Source region for an encrypted replica DB cluster.
  final pulumi.Input<String?>? sourceRegion,

  /// Whether the DB cluster is encrypted. The default is `false` for `provisioned` `engineMode` and `true` for `serverless` `engineMode`. When restoring an unencrypted `snapshotIdentifier`, the `kmsKeyId` argument must be provided to encrypt the restored cluster. The provider will only perform drift detection if a configuration value is provided.
  final pulumi.Input<bool?>? storageEncrypted,

  /// (Forces new for Multi-AZ DB clusters) Specifies the storage type to be associated with the DB cluster. For Aurora DB clusters, `storageType` modifications can be done in-place. For Multi-AZ DB Clusters, the `iops` argument must also be set. Valid values are: `""`, `aurora-iopt1` (Aurora DB Clusters); `io1`, `io2`, `gp3` (Multi-AZ DB Clusters). Default: `""` (Aurora DB Clusters); `io1` (Multi-AZ DB Clusters).
  final pulumi.Input<String?>? storageType,

  /// Map of tags to assign to the DB cluster. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Order in which the clusters are upgraded (`first`, `second`, `last`). See [the AWS documentation](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/Aurora.Maintenance.AMVU.UpgradeRollout.html) for details.
  final pulumi.Input<String?>? upgradeRolloutOrder,

  /// List of VPC security groups to associate with the Cluster
  final pulumi.Input<List<String>?>? vpcSecurityGroupIds,

  /// Set of RDS event categories (for example `failure`, `maintenance`) to check for after create and update operations. If set, the provider describes RDS events reported for this cluster during the operation and surfaces a warning diagnostic, with the RDS event message, for each one found in these categories. Has no effect if unset; see [DescribeEvents](https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_DescribeEvents.html) and the `aws.rds.getEvents` data source for the source of these events. Requires the `rds:DescribeEvents` IAM permission when set.
  final pulumi.Input<List<String>?>? warningEventCategories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedStorage': ?allocatedStorage,
      'allowMajorVersionUpgrade': ?allowMajorVersionUpgrade,
      'applyImmediately': ?applyImmediately,
      'arn': ?arn,
      'autoMinorVersionUpgrade': ?autoMinorVersionUpgrade,
      'availabilityZones': ?availabilityZones,
      'backtrackWindow': ?backtrackWindow,
      'backupRetentionPeriod': ?backupRetentionPeriod,
      'caCertificateIdentifier': ?caCertificateIdentifier,
      'caCertificateValidTill': ?caCertificateValidTill,
      'clusterIdentifier': ?clusterIdentifier,
      'clusterIdentifierPrefix': ?clusterIdentifierPrefix,
      'clusterMembers': ?clusterMembers,
      'clusterResourceId': ?clusterResourceId,
      'clusterScalabilityType': ?clusterScalabilityType,
      'copyTagsToSnapshot': ?copyTagsToSnapshot,
      'databaseInsightsMode': ?databaseInsightsMode,
      'databaseName': ?databaseName,
      'dbClusterInstanceClass': ?dbClusterInstanceClass,
      'dbClusterParameterGroupName': ?dbClusterParameterGroupName,
      'dbInstanceParameterGroupName': ?dbInstanceParameterGroupName,
      'dbSubnetGroupName': ?dbSubnetGroupName,
      'dbSystemId': ?dbSystemId,
      'deleteAutomatedBackups': ?deleteAutomatedBackups,
      'deletionProtection': ?deletionProtection,
      'domain': ?domain,
      'domainIamRoleName': ?domainIamRoleName,
      'enableGlobalWriteForwarding': ?enableGlobalWriteForwarding,
      'enableHttpEndpoint': ?enableHttpEndpoint,
      'enableLocalWriteForwarding': ?enableLocalWriteForwarding,
      'enabledCloudwatchLogsExports': ?enabledCloudwatchLogsExports,
      'endpoint': ?endpoint,
      'engine': ?engine,
      'engineLifecycleSupport': ?engineLifecycleSupport,
      'engineMode': ?engineMode,
      'engineVersion': ?engineVersion,
      'engineVersionActual': ?engineVersionActual,
      'finalSnapshotIdentifier': ?finalSnapshotIdentifier,
      'globalClusterIdentifier': ?globalClusterIdentifier,
      'hostedZoneId': ?hostedZoneId,
      'iamDatabaseAuthenticationEnabled': ?iamDatabaseAuthenticationEnabled,
      'iamRoles': ?iamRoles,
      'iops': ?iops,
      'kmsKeyId': ?kmsKeyId,
      'manageMasterUserPassword': ?manageMasterUserPassword,
      'masterPassword': ?masterPassword,
      'masterPasswordWo': ?masterPasswordWo,
      'masterPasswordWoVersion': ?masterPasswordWoVersion,
      'masterUserSecretKmsKeyId': ?masterUserSecretKmsKeyId,
      'masterUserSecrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterMasterUserSecret>,
            List<Map<String, dynamic>>
          >(
            masterUserSecrets,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterMasterUserSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'masterUsername': ?masterUsername,
      'monitoringInterval': ?monitoringInterval,
      'monitoringRoleArn': ?monitoringRoleArn,
      'networkType': ?networkType,
      'performanceInsightsEnabled': ?performanceInsightsEnabled,
      'performanceInsightsKmsKeyId': ?performanceInsightsKmsKeyId,
      'performanceInsightsRetentionPeriod': ?performanceInsightsRetentionPeriod,
      'port': ?port,
      'preferredBackupWindow': ?preferredBackupWindow,
      'preferredMaintenanceWindow': ?preferredMaintenanceWindow,
      'publiclyAccessible': ?publiclyAccessible,
      'readerEndpoint': ?readerEndpoint,
      'region': ?region,
      'replicationSourceIdentifier': ?replicationSourceIdentifier,
      'restoreToPointInTime':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterRestoreToPointInTime,
            Map<String, dynamic>
          >(restoreToPointInTime, (value) => value.toMap()),
      's3Import':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterS3Import,
            Map<String, dynamic>
          >(s3Import, (value) => value.toMap()),
      'scalingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterScalingConfiguration,
            Map<String, dynamic>
          >(scalingConfiguration, (value) => value.toMap()),
      'serverlessv2ScalingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterServerlessv2ScalingConfiguration,
            Map<String, dynamic>
          >(serverlessv2ScalingConfiguration, (value) => value.toMap()),
      'skipFinalSnapshot': ?skipFinalSnapshot,
      'snapshotIdentifier': ?snapshotIdentifier,
      'sourceRegion': ?sourceRegion,
      'storageEncrypted': ?storageEncrypted,
      'storageType': ?storageType,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'upgradeRolloutOrder': ?upgradeRolloutOrder,
      'vpcSecurityGroupIds': ?vpcSecurityGroupIds,
      'warningEventCategories': ?warningEventCategories,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedStorage: pulumi.decodeOptionalInput(
        map['allocatedStorage'],
        pulumi.decodeInt,
      ),
      allowMajorVersionUpgrade: pulumi.decodeOptionalInput(
        map['allowMajorVersionUpgrade'],
        pulumi.decodeBool,
      ),
      applyImmediately: pulumi.decodeOptionalInput(
        map['applyImmediately'],
        pulumi.decodeBool,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      autoMinorVersionUpgrade: pulumi.decodeOptionalInput(
        map['autoMinorVersionUpgrade'],
        pulumi.decodeBool,
      ),
      availabilityZones: pulumi.decodeOptionalInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      backtrackWindow: pulumi.decodeOptionalInput(
        map['backtrackWindow'],
        pulumi.decodeInt,
      ),
      backupRetentionPeriod: pulumi.decodeOptionalInput(
        map['backupRetentionPeriod'],
        pulumi.decodeInt,
      ),
      caCertificateIdentifier: pulumi.decodeOptionalInput(
        map['caCertificateIdentifier'],
        pulumi.decodeString,
      ),
      caCertificateValidTill: pulumi.decodeOptionalInput(
        map['caCertificateValidTill'],
        pulumi.decodeString,
      ),
      clusterIdentifier: pulumi.decodeOptionalInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      clusterIdentifierPrefix: pulumi.decodeOptionalInput(
        map['clusterIdentifierPrefix'],
        pulumi.decodeString,
      ),
      clusterMembers: pulumi.decodeOptionalInput(
        map['clusterMembers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clusterResourceId: pulumi.decodeOptionalInput(
        map['clusterResourceId'],
        pulumi.decodeString,
      ),
      clusterScalabilityType: pulumi.decodeOptionalInput(
        map['clusterScalabilityType'],
        pulumi.decodeString,
      ),
      copyTagsToSnapshot: pulumi.decodeOptionalInput(
        map['copyTagsToSnapshot'],
        pulumi.decodeBool,
      ),
      databaseInsightsMode: pulumi.decodeOptionalInput(
        map['databaseInsightsMode'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      dbClusterInstanceClass: pulumi.decodeOptionalInput(
        map['dbClusterInstanceClass'],
        pulumi.decodeString,
      ),
      dbClusterParameterGroupName: pulumi.decodeOptionalInput(
        map['dbClusterParameterGroupName'],
        pulumi.decodeString,
      ),
      dbInstanceParameterGroupName: pulumi.decodeOptionalInput(
        map['dbInstanceParameterGroupName'],
        pulumi.decodeString,
      ),
      dbSubnetGroupName: pulumi.decodeOptionalInput(
        map['dbSubnetGroupName'],
        pulumi.decodeString,
      ),
      dbSystemId: pulumi.decodeOptionalInput(
        map['dbSystemId'],
        pulumi.decodeString,
      ),
      deleteAutomatedBackups: pulumi.decodeOptionalInput(
        map['deleteAutomatedBackups'],
        pulumi.decodeBool,
      ),
      deletionProtection: pulumi.decodeOptionalInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      domainIamRoleName: pulumi.decodeOptionalInput(
        map['domainIamRoleName'],
        pulumi.decodeString,
      ),
      enableGlobalWriteForwarding: pulumi.decodeOptionalInput(
        map['enableGlobalWriteForwarding'],
        pulumi.decodeBool,
      ),
      enableHttpEndpoint: pulumi.decodeOptionalInput(
        map['enableHttpEndpoint'],
        pulumi.decodeBool,
      ),
      enableLocalWriteForwarding: pulumi.decodeOptionalInput(
        map['enableLocalWriteForwarding'],
        pulumi.decodeBool,
      ),
      enabledCloudwatchLogsExports: pulumi.decodeOptionalInput(
        map['enabledCloudwatchLogsExports'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      engine: pulumi.decodeOptionalInput(map['engine'], (value) => value),
      engineLifecycleSupport: pulumi.decodeOptionalInput(
        map['engineLifecycleSupport'],
        pulumi.decodeString,
      ),
      engineMode: pulumi.decodeOptionalInput(
        map['engineMode'],
        (value) => value,
      ),
      engineVersion: pulumi.decodeOptionalInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      engineVersionActual: pulumi.decodeOptionalInput(
        map['engineVersionActual'],
        pulumi.decodeString,
      ),
      finalSnapshotIdentifier: pulumi.decodeOptionalInput(
        map['finalSnapshotIdentifier'],
        pulumi.decodeString,
      ),
      globalClusterIdentifier: pulumi.decodeOptionalInput(
        map['globalClusterIdentifier'],
        pulumi.decodeString,
      ),
      hostedZoneId: pulumi.decodeOptionalInput(
        map['hostedZoneId'],
        pulumi.decodeString,
      ),
      iamDatabaseAuthenticationEnabled: pulumi.decodeOptionalInput(
        map['iamDatabaseAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      iamRoles: pulumi.decodeOptionalInput(
        map['iamRoles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      iops: pulumi.decodeOptionalInput(map['iops'], pulumi.decodeInt),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      manageMasterUserPassword: pulumi.decodeOptionalInput(
        map['manageMasterUserPassword'],
        pulumi.decodeBool,
      ),
      masterPassword: pulumi.decodeOptionalInput(
        map['masterPassword'],
        pulumi.decodeString,
      ),
      masterPasswordWo: pulumi.decodeOptionalInput(
        map['masterPasswordWo'],
        pulumi.decodeString,
      ),
      masterPasswordWoVersion: pulumi.decodeOptionalInput(
        map['masterPasswordWoVersion'],
        pulumi.decodeInt,
      ),
      masterUserSecretKmsKeyId: pulumi.decodeOptionalInput(
        map['masterUserSecretKmsKeyId'],
        pulumi.decodeString,
      ),
      masterUserSecrets: pulumi.decodeOptionalInput(
        map['masterUserSecrets'],
        (value) =>
            pulumi.decodeObjectList(value, ClusterMasterUserSecret.fromMap),
      ),
      masterUsername: pulumi.decodeOptionalInput(
        map['masterUsername'],
        pulumi.decodeString,
      ),
      monitoringInterval: pulumi.decodeOptionalInput(
        map['monitoringInterval'],
        pulumi.decodeInt,
      ),
      monitoringRoleArn: pulumi.decodeOptionalInput(
        map['monitoringRoleArn'],
        pulumi.decodeString,
      ),
      networkType: pulumi.decodeOptionalInput(
        map['networkType'],
        pulumi.decodeString,
      ),
      performanceInsightsEnabled: pulumi.decodeOptionalInput(
        map['performanceInsightsEnabled'],
        pulumi.decodeBool,
      ),
      performanceInsightsKmsKeyId: pulumi.decodeOptionalInput(
        map['performanceInsightsKmsKeyId'],
        pulumi.decodeString,
      ),
      performanceInsightsRetentionPeriod: pulumi.decodeOptionalInput(
        map['performanceInsightsRetentionPeriod'],
        pulumi.decodeInt,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      preferredBackupWindow: pulumi.decodeOptionalInput(
        map['preferredBackupWindow'],
        pulumi.decodeString,
      ),
      preferredMaintenanceWindow: pulumi.decodeOptionalInput(
        map['preferredMaintenanceWindow'],
        pulumi.decodeString,
      ),
      publiclyAccessible: pulumi.decodeOptionalInput(
        map['publiclyAccessible'],
        pulumi.decodeBool,
      ),
      readerEndpoint: pulumi.decodeOptionalInput(
        map['readerEndpoint'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicationSourceIdentifier: pulumi.decodeOptionalInput(
        map['replicationSourceIdentifier'],
        pulumi.decodeString,
      ),
      restoreToPointInTime: pulumi.decodeOptionalObjectInput(
        map['restoreToPointInTime'],
        ClusterRestoreToPointInTime.fromMap,
      ),
      s3Import: pulumi.decodeOptionalObjectInput(
        map['s3Import'],
        ClusterS3Import.fromMap,
      ),
      scalingConfiguration: pulumi.decodeOptionalObjectInput(
        map['scalingConfiguration'],
        ClusterScalingConfiguration.fromMap,
      ),
      serverlessv2ScalingConfiguration: pulumi.decodeOptionalObjectInput(
        map['serverlessv2ScalingConfiguration'],
        ClusterServerlessv2ScalingConfiguration.fromMap,
      ),
      skipFinalSnapshot: pulumi.decodeOptionalInput(
        map['skipFinalSnapshot'],
        pulumi.decodeBool,
      ),
      snapshotIdentifier: pulumi.decodeOptionalInput(
        map['snapshotIdentifier'],
        pulumi.decodeString,
      ),
      sourceRegion: pulumi.decodeOptionalInput(
        map['sourceRegion'],
        pulumi.decodeString,
      ),
      storageEncrypted: pulumi.decodeOptionalInput(
        map['storageEncrypted'],
        pulumi.decodeBool,
      ),
      storageType: pulumi.decodeOptionalInput(
        map['storageType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      upgradeRolloutOrder: pulumi.decodeOptionalInput(
        map['upgradeRolloutOrder'],
        pulumi.decodeString,
      ),
      vpcSecurityGroupIds: pulumi.decodeOptionalInput(
        map['vpcSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      warningEventCategories: pulumi.decodeOptionalInput(
        map['warningEventCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
