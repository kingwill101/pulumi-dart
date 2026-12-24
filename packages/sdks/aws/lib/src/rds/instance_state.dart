// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_blue_green_update.dart';
import 'instance_listener_endpoint.dart';
import 'instance_master_user_secret.dart';
import 'instance_restore_to_point_in_time.dart';
import 'instance_s3_import.dart';

/// Input properties used for looking up and filtering Instance resources.
class const InstanceState({
  /// DNS address of the DB instance.
  final pulumi.Input<String?>? address,

  /// Allocated storage in gibibytes. Required unless a `snapshotIdentifier`, `replicateSourceDb`, or `replicateSourceDbCluster` is provided. If `maxAllocatedStorage` is configured, this argument represents the initial storage allocation and differences from the configuration will be ignored automatically when Storage Autoscaling occurs. If `replicateSourceDb` or `replicateSourceDbCluster` is set, the value is ignored during the creation of the instance.
  final pulumi.Input<int?>? allocatedStorage,

  /// Whether major version upgrades are allowed. Changing this parameter does not result in an outage and the change is asynchronously applied as soon as possible.
  final pulumi.Input<bool?>? allowMajorVersionUpgrade,

  /// Whether any database modifications are applied immediately, or during the next maintenance window. Default is `false`. See [Amazon RDS Documentation for more information.](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Overview.DBInstance.Modifying.html)
  final pulumi.Input<bool?>? applyImmediately,

  /// ARN of the RDS instance.
  final pulumi.Input<String?>? arn,

  /// Whether minor engine upgrades will be applied automatically to the DB instance during the maintenance window. Defaults to true.
  final pulumi.Input<bool?>? autoMinorVersionUpgrade,

  /// AZ for the RDS instance.
  final pulumi.Input<String?>? availabilityZone,

  /// Days to retain backups for. Must be between `0` and `35`. Default is `0`. Must be greater than `0` if the database is used as a source for a [Read Replica](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Overview.Replication.html), uses low-downtime updates, or will use [RDS Blue/Green deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/blue-green-deployments.html).
  final pulumi.Input<int?>? backupRetentionPeriod,

  /// Where automated backups and manual snapshots are stored. Possible values are `region` (default) and `outposts`. See [Working with Amazon RDS on AWS Outposts](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-on-outposts.html) for more information.
  final pulumi.Input<String?>? backupTarget,

  /// Daily time range (in UTC) during which automated backups are created if they are enabled. Example: "09:46-10:16". Must not overlap with `maintenanceWindow`.
  final pulumi.Input<String?>? backupWindow,

  /// Enables low-downtime updates using [RDS Blue/Green deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/blue-green-deployments.html). See `blueGreenUpdate` Block below.
  final pulumi.Input<InstanceBlueGreenUpdate?>? blueGreenUpdate,

  /// Identifier of the CA certificate for the DB instance.
  final pulumi.Input<String?>? caCertIdentifier,

  /// Character set name to use for DB encoding in Oracle and Microsoft SQL instances (collation). This can't be changed. See [Oracle Character Sets Supported in Amazon RDS](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Appendix.OracleCharacterSets.html) or [Server-Level Collation for Microsoft SQL Server](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Appendix.SQLServer.CommonDBATasks.Collation.html) for more information. Cannot be set with `replicateSourceDb`, `replicateSourceDbCluster`, `restoreToPointInTime`, `s3Import`, or `snapshotIdentifier`.
  final pulumi.Input<String?>? characterSetName,

  /// Copy all Instance `tags` to snapshots. Default is `false`.
  final pulumi.Input<bool?>? copyTagsToSnapshot,

  /// Instance profile associated with the underlying Amazon EC2 instance of an RDS Custom DB instance.
  final pulumi.Input<String?>? customIamInstanceProfile,

  /// Whether to enable a customer-owned IP address (CoIP) for an RDS on Outposts DB instance. See [CoIP for RDS on Outposts](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-on-outposts.html#rds-on-outposts.coip) for more information.
  final pulumi.Input<bool?>? customerOwnedIpEnabled,

  /// Mode of Database Insights that is enabled for the instance. Valid values: `standard`, `advanced` .
  final pulumi.Input<String?>? databaseInsightsMode,

  /// Name of the database to create when the DB instance is created. If this parameter is not specified, no database is created in the DB instance. Note that this does not apply for Oracle or SQL Server engines. See the [AWS documentation](https://awscli.amazonaws.com/v2/documentation/api/latest/reference/rds/create-db-instance.html) for more details on what applies for those engines. If you are providing an Oracle DB name, it needs to be in all upper case. Cannot be specified for a replica.
  final pulumi.Input<String?>? dbName,

  /// Name of DB subnet group. DB instance will be created in the VPC associated with the DB subnet group. If unspecified, will be created in the `default` Subnet Group. When working with read replicas created in the same region, defaults to the Subnet Group Name of the source DB. When working with read replicas created in a different region, defaults to the `default` Subnet Group. See [DBSubnetGroupName in API action CreateDBInstanceReadReplica](https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_CreateDBInstanceReadReplica.html) for additional read replica constraints.
  final pulumi.Input<String?>? dbSubnetGroupName,

  /// Use a dedicated log volume (DLV) for the DB instance. Requires Provisioned IOPS. See the [AWS documentation](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_PIOPS.StorageTypes.html#USER_PIOPS.dlv) for more details.
  final pulumi.Input<bool?>? dedicatedLogVolume,

  /// Whether to remove automated backups immediately after the DB instance is deleted. Default is `true`.
  final pulumi.Input<bool?>? deleteAutomatedBackups,

  /// If the DB instance should have deletion protection enabled. The database can't be deleted when this value is set to `true`. The default is `false`.
  final pulumi.Input<bool?>? deletionProtection,

  /// ID of the Directory Service Active Directory domain to create the instance in. Conflicts with `domainFqdn`, `domainOu`, `domainAuthSecretArn` and a `domainDnsIps`.
  final pulumi.Input<String?>? domain,

  /// ARN for the Secrets Manager secret with the self managed Active Directory credentials for the user joining the domain. Conflicts with `domain` and `domainIamRoleName`.
  final pulumi.Input<String?>? domainAuthSecretArn,

  /// IPv4 DNS IP addresses of your primary and secondary self managed Active Directory domain controllers. Two IP addresses must be provided. If there isn't a secondary domain controller, use the IP address of the primary domain controller for both entries in the list. Conflicts with `domain` and `domainIamRoleName`.
  final pulumi.Input<List<String>?>? domainDnsIps,

  /// Fully qualified domain name (FQDN) of the self managed Active Directory domain. Conflicts with `domain` and `domainIamRoleName`.
  final pulumi.Input<String?>? domainFqdn,

  /// Name of the IAM role to be used when making API calls to the Directory Service. Conflicts with `domainFqdn`, `domainOu`, `domainAuthSecretArn` and a `domainDnsIps`.
  final pulumi.Input<String?>? domainIamRoleName,

  /// Self managed Active Directory organizational unit for your DB instance to join. Conflicts with `domain` and `domainIamRoleName`.
  final pulumi.Input<String?>? domainOu,

  /// Set of log types to enable for exporting to CloudWatch logs. If omitted, no logs will be exported. For supported values, see the EnableCloudwatchLogsExports.member.N parameter in [API action CreateDBInstance](https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_CreateDBInstance.html).
  final pulumi.Input<List<String>?>? enabledCloudwatchLogsExports,

  /// Connection endpoint in `address:port` format.
  final pulumi.Input<String?>? endpoint,

  /// Database engine to use. Required unless a `snapshotIdentifier`, `replicateSourceDb`, or `replicateSourceDbCluster` is provided. For supported values, see the Engine parameter in [API action CreateDBInstance](https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_CreateDBInstance.html). Note that for Amazon Aurora instances the engine must match the DB cluster's engine'. For information on the difference between the available Aurora MySQL engines see [Comparison between Aurora MySQL 1 and Aurora MySQL 2](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/AuroraMySQL.Updates.20180206.html) in the Amazon RDS User Guide.
  final pulumi.Input<String?>? engine,

  /// Life cycle type for this DB instance. This setting applies only to RDS for MySQL and RDS for PostgreSQL. Valid values are `open-source-rds-extended-support`, `open-source-rds-extended-support-disabled`. Default value is `open-source-rds-extended-support`. [Using Amazon RDS Extended Support]: https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/extended-support.html
  final pulumi.Input<String?>? engineLifecycleSupport,

  /// Engine version to use. If `autoMinorVersionUpgrade` is enabled, you can provide a prefix of the version such as `8.0` (for `8.0.36`). The actual engine version used is returned in the attribute `engineVersionActual`, see Attribute Reference below. For supported values, see the EngineVersion parameter in [API action CreateDBInstance](https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_CreateDBInstance.html). Note that for Amazon Aurora instances the engine version must match the DB cluster's engine version'.
  final pulumi.Input<String?>? engineVersion,

  /// Running version of the database.
  final pulumi.Input<String?>? engineVersionActual,

  /// Name of your final DB snapshot when this DB instance is deleted. Must be provided if `skipFinalSnapshot` is set to `false`. The value must begin with a letter, only contain alphanumeric characters and hyphens, and not end with a hyphen or contain two consecutive hyphens. Must not be provided when deleting a read replica.
  final pulumi.Input<String?>? finalSnapshotIdentifier,

  /// ID that Amazon Route 53 assigns when you create a hosted zone.
  final pulumi.Input<String?>? hostedZoneId,

  /// Whether mappings of AWS Identity and Access Management (IAM) accounts to database accounts is enabled.
  final pulumi.Input<bool?>? iamDatabaseAuthenticationEnabled,

  /// Name of the RDS instance, if omitted, this provider will assign a random, unique identifier. Required if `restoreToPointInTime` is specified.
  final pulumi.Input<String?>? identifier,

  /// Creates a unique identifier beginning with the specified prefix. Conflicts with `identifier`.
  final pulumi.Input<String?>? identifierPrefix,

  /// Instance type of the RDS instance.
  final pulumi.Input<dynamic>? instanceClass,

  /// Amount of provisioned IOPS. Setting this implies a storageType of "io1" or "io2". Can only be set when `storageType` is `"io1"`, `"io2` or `"gp3"`. Cannot be specified for gp3 storage if the `allocatedStorage` value is below a per-`engine` threshold. See the [RDS User Guide](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_Storage.html#gp3-storage) for details.
  final pulumi.Input<int?>? iops,

  /// ARN for the KMS encryption key. If creating an encrypted replica, set this to the destination KMS ARN.
  final pulumi.Input<String?>? kmsKeyId,

  /// Latest time, in UTC [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8), to which a database can be restored with point-in-time restore.
  final pulumi.Input<String?>? latestRestorableTime,

  /// License model information for this DB instance. Valid values for this field are as follows: RDS for MariaDB: `general-public-license`; RDS for Microsoft SQL Server: `license-included`; RDS for MySQL: `general-public-license`; RDS for Oracle: `bring-your-own-license | license-included`; RDS for PostgreSQL: `postgresql-license`.
  final pulumi.Input<String?>? licenseModel,

  /// Listener connection endpoint for SQL Server Always On. See `listenerEndpoint` Block below.
  final pulumi.Input<List<InstanceListenerEndpoint>?>? listenerEndpoints,

  /// Window to perform maintenance in. Syntax: "ddd:hh24:mi-ddd:hh24:mi". Eg: "Mon:00:00-Mon:03:00". See [RDS Maintenance Window docs](http://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_UpgradeDBInstance.Maintenance.html#AdjustingTheMaintenanceWindow) for more information.
  final pulumi.Input<String?>? maintenanceWindow,

  /// Set to true to allow RDS to manage the master user password in Secrets Manager. Cannot be set if `password` or `passwordWo` is provided.
  final pulumi.Input<bool?>? manageMasterUserPassword,

  /// Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias name for the KMS key. To use a KMS key in a different Amazon Web Services account, specify the key ARN or alias ARN. If not specified, the default KMS key for your Amazon Web Services account is used.
  final pulumi.Input<String?>? masterUserSecretKmsKeyId,

  /// Block that specifies the master user secret. Only available when `manageMasterUserPassword` is set to true. See `masterUserSecret` Block below.
  final pulumi.Input<List<InstanceMasterUserSecret>?>? masterUserSecrets,

  /// Maximum storage (in GiB) that Amazon RDS can automatically scale to for this DB instance. By default, Storage Autoscaling is disabled. To enable Storage Autoscaling, set `maxAllocatedStorage` to **greater than or equal to** `allocatedStorage`. Setting `maxAllocatedStorage` to 0 explicitly disables Storage Autoscaling. When configured, changes to `allocatedStorage` will be automatically ignored as the storage can dynamically scale.
  final pulumi.Input<int?>? maxAllocatedStorage,

  /// Interval, in seconds, between points when Enhanced Monitoring metrics are collected for the DB instance. To disable collecting Enhanced Monitoring metrics, specify 0. The default is 0. Valid Values: 0, 1, 5, 10, 15, 30, 60.
  final pulumi.Input<int?>? monitoringInterval,

  /// ARN for the IAM role that permits RDS to send enhanced monitoring metrics to CloudWatch Logs. You can find more information on the [AWS Documentation](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Monitoring.html) what IAM permissions are needed to allow Enhanced Monitoring for RDS Instances.
  final pulumi.Input<String?>? monitoringRoleArn,

  /// Whether the RDS instance is multi-AZ.
  final pulumi.Input<bool?>? multiAz,

  /// Whether to use the multi-tenant configuration of the Oracle CDB architecture. Only valid for RDS for Oracle CDB engines (`oracle-ee-cdb` and `oracle-se2-cdb`). Changing from `false` to `true` converts the instance in place and requires `applyImmediately = true`; RDS also applies any pending modifications at that time. Restored instances and read replicas are converted after creation. Conversion is irreversible, so changing from `true` to `false` forces a new resource. After conversion, RDS rejects changes to `password`, `passwordWo`, and `manageMasterUserPassword` on the instance; manage master user credentials on the tenant database instead. Additional tenant databases are managed outside this resource. See the [AWS documentation](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Oracle.Concepts.CDBs.html) for details.
  final pulumi.Input<bool?>? multiTenant,

  /// National character set is used in the NCHAR, NVARCHAR2, and NCLOB data types for Oracle instances. This can't be changed. See [Oracle Character Sets Supported in Amazon RDS](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Appendix.OracleCharacterSets.html).
  final pulumi.Input<String?>? ncharCharacterSetName,

  /// Network type of the DB instance. Valid values: `IPV4`, `DUAL`.
  final pulumi.Input<String?>? networkType,

  /// Name of the DB option group to associate.
  final pulumi.Input<String?>? optionGroupName,

  /// Name of the DB parameter group to associate.
  final pulumi.Input<String?>? parameterGroupName,

  /// Password for the master DB user. Note that this may show up in logs, and it will be stored in the state file. Cannot be set if `manageMasterUserPassword` is set to `true`.
  final pulumi.Input<String?>? password,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Password for the master DB user. Note that this may show up in logs. Cannot be set if `manageMasterUserPassword` is set to `true`. If set, requires `passwordWoVersion` to be set.
  final pulumi.Input<String?>? passwordWo,

  /// Required when `passwordWo` is set. Changing this value triggers an update to `passwordWo`.
  final pulumi.Input<int?>? passwordWoVersion,

  /// Whether Performance Insights are enabled. Defaults to false.
  final pulumi.Input<bool?>? performanceInsightsEnabled,

  /// ARN for the KMS key to encrypt Performance Insights data. When specifying `performanceInsightsKmsKeyId`, `performanceInsightsEnabled` needs to be set to true. Once KMS key is set, it can never be changed.
  final pulumi.Input<String?>? performanceInsightsKmsKeyId,

  /// Amount of time in days to retain Performance Insights data. Valid values are `7`, `731` (2 years) or a multiple of `31`. When specifying `performanceInsightsRetentionPeriod`, `performanceInsightsEnabled` needs to be set to true. Defaults to '7'.
  final pulumi.Input<int?>? performanceInsightsRetentionPeriod,

  /// Port on which the DB accepts connections.
  final pulumi.Input<int?>? port,

  /// Bool to control if instance is publicly accessible. Default is `false`.
  final pulumi.Input<bool?>? publiclyAccessible,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether the replica is in either `mounted` or `open-read-only` mode. This attribute is only supported by Oracle instances. Oracle replicas operate in `open-read-only` mode unless otherwise specified. See [Working with Oracle Read Replicas](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/oracle-read-replicas.html) for more information.
  final pulumi.Input<String?>? replicaMode,

  /// List of read replica identifiers associated with this instance.
  final pulumi.Input<List<String>?>? replicas,

  /// Set this to specify that this resource is a Replica database, and to use this value as the source database. If replicating an Amazon RDS Database Instance in the same region, use the `identifier` of the source DB, unless also specifying the `dbSubnetGroupName`. If specifying the `dbSubnetGroupName` in the same region, use the `arn` of the source DB. If replicating an Instance in a different region, use the `arn` of the source DB. Note that if you are creating a cross-region replica of an encrypted database you will also need to specify a `kmsKeyId`. See [DB Instance Replication](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Overview.Replication.html) and [Working with PostgreSQL and MySQL Read Replicas](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_ReadRepl.html) for more information on using Replication.
  final pulumi.Input<String?>? replicateSourceDb,

  /// Identifier of a Multi-AZ DB cluster to use as the source for this read replica. Use the cluster's `clusterIdentifier`, not its ARN. The source cluster must be in the same region as the replica and have a `backupRetentionPeriod` greater than `0`. Conflicts with `replicateSourceDb`. The replica inherits encryption from the source cluster, so set `storageEncrypted` to match the cluster, otherwise Pulumi plans to replace the replica. See [Creating a DB instance read replica from a Multi-AZ DB cluster](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_MultiAZDBCluster_ReadRepl.html) for more information.
  final pulumi.Input<String?>? replicateSourceDbCluster,

  /// RDS Resource ID of this instance.
  final pulumi.Input<String?>? resourceId,

  /// Configuration block for restoring a DB instance to an arbitrary point in time. Requires the `identifier` argument to be set with the name of the new DB instance to be created. See `restoreToPointInTime` Block below for details.
  final pulumi.Input<InstanceRestoreToPointInTime?>? restoreToPointInTime,

  /// Restore from a Percona XtraBackup in S3. See [Importing Data into an Amazon RDS MySQL DB Instance](http://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/MySQL.Procedural.Importing.html). See `s3Import` Block below.
  final pulumi.Input<InstanceS3Import?>? s3Import,

  /// Whether a final DB snapshot is created before the DB instance is deleted. If true is specified, no DBSnapshot is created. If false is specified, a DB snapshot is created before the DB instance is deleted, using the value from `finalSnapshotIdentifier`. Default is `false`.
  final pulumi.Input<bool?>? skipFinalSnapshot,

  /// Whether or not to create this database from a snapshot. This corresponds to the snapshot ID you'd find in the RDS console, e.g: rds:production-2015-06-26-06-05.
  final pulumi.Input<String?>? snapshotIdentifier,

  /// RDS instance status.
  final pulumi.Input<String?>? status,

  /// Whether the DB instance is encrypted. Note that if you are creating a cross-region read replica this field is ignored and you should instead declare `kmsKeyId` with a valid ARN. The default is `false` if not specified.
  final pulumi.Input<bool?>? storageEncrypted,

  /// Storage throughput value for the DB instance. Can only be set when `storageType` is `"gp3"`. Cannot be specified if the `allocatedStorage` value is below a per-`engine` threshold. See the [RDS User Guide](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_Storage.html#gp3-storage) for details.
  final pulumi.Input<int?>? storageThroughput,

  /// One of "standard" (magnetic), "gp2" (general purpose SSD), "gp3" (general purpose SSD that needs `iops` independently) "io1" (provisioned IOPS SSD) or "io2" (block express storage provisioned IOPS SSD). The default is "io1" if `iops` is specified, "gp2" if not.
  final pulumi.Input<dynamic>? storageType,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Time zone of the DB instance. `timezone` is currently only supported by Microsoft SQL Server. The `timezone` can only be set on creation. See [MSSQL User Guide](http://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_SQLServer.html#SQLServer.Concepts.General.TimeZone) for more information.
  final pulumi.Input<String?>? timezone,

  /// Order in which the instances are upgraded (`first`, `second`, `last`). See [the AWS documentation](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/Aurora.Maintenance.AMVU.UpgradeRollout.html) for details.
  final pulumi.Input<String?>? upgradeRolloutOrder,

  /// Whether to upgrade the storage file system configuration on the read replica. Can only be set with `replicateSourceDb`.
  final pulumi.Input<bool?>? upgradeStorageConfig,

  /// Username for the master DB user. Required unless a `snapshotIdentifier`, `replicateSourceDb`, or `replicateSourceDbCluster` is provided. Cannot be specified for a replica.
  final pulumi.Input<String?>? username,

  /// List of VPC security groups to associate.
  final pulumi.Input<List<String>?>? vpcSecurityGroupIds,

  /// Set of RDS event categories (for example `failure`, `maintenance`) to check for after create and update operations. If set, the provider describes RDS events reported for this instance during the operation and surfaces a warning diagnostic, with the RDS event message, for each one found in these categories. Has no effect if unset; see [DescribeEvents](https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_DescribeEvents.html) and the `aws.rds.getEvents` data source for the source of these events. Requires the `rds:DescribeEvents` IAM permission when set.
  final pulumi.Input<List<String>?>? warningEventCategories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'allocatedStorage': ?allocatedStorage,
      'allowMajorVersionUpgrade': ?allowMajorVersionUpgrade,
      'applyImmediately': ?applyImmediately,
      'arn': ?arn,
      'autoMinorVersionUpgrade': ?autoMinorVersionUpgrade,
      'availabilityZone': ?availabilityZone,
      'backupRetentionPeriod': ?backupRetentionPeriod,
      'backupTarget': ?backupTarget,
      'backupWindow': ?backupWindow,
      'blueGreenUpdate':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceBlueGreenUpdate,
            Map<String, dynamic>
          >(blueGreenUpdate, (value) => value.toMap()),
      'caCertIdentifier': ?caCertIdentifier,
      'characterSetName': ?characterSetName,
      'copyTagsToSnapshot': ?copyTagsToSnapshot,
      'customIamInstanceProfile': ?customIamInstanceProfile,
      'customerOwnedIpEnabled': ?customerOwnedIpEnabled,
      'databaseInsightsMode': ?databaseInsightsMode,
      'dbName': ?dbName,
      'dbSubnetGroupName': ?dbSubnetGroupName,
      'dedicatedLogVolume': ?dedicatedLogVolume,
      'deleteAutomatedBackups': ?deleteAutomatedBackups,
      'deletionProtection': ?deletionProtection,
      'domain': ?domain,
      'domainAuthSecretArn': ?domainAuthSecretArn,
      'domainDnsIps': ?domainDnsIps,
      'domainFqdn': ?domainFqdn,
      'domainIamRoleName': ?domainIamRoleName,
      'domainOu': ?domainOu,
      'enabledCloudwatchLogsExports': ?enabledCloudwatchLogsExports,
      'endpoint': ?endpoint,
      'engine': ?engine,
      'engineLifecycleSupport': ?engineLifecycleSupport,
      'engineVersion': ?engineVersion,
      'engineVersionActual': ?engineVersionActual,
      'finalSnapshotIdentifier': ?finalSnapshotIdentifier,
      'hostedZoneId': ?hostedZoneId,
      'iamDatabaseAuthenticationEnabled': ?iamDatabaseAuthenticationEnabled,
      'identifier': ?identifier,
      'identifierPrefix': ?identifierPrefix,
      'instanceClass': ?instanceClass,
      'iops': ?iops,
      'kmsKeyId': ?kmsKeyId,
      'latestRestorableTime': ?latestRestorableTime,
      'licenseModel': ?licenseModel,
      'listenerEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceListenerEndpoint>,
            List<Map<String, dynamic>>
          >(
            listenerEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceListenerEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maintenanceWindow': ?maintenanceWindow,
      'manageMasterUserPassword': ?manageMasterUserPassword,
      'masterUserSecretKmsKeyId': ?masterUserSecretKmsKeyId,
      'masterUserSecrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceMasterUserSecret>,
            List<Map<String, dynamic>>
          >(
            masterUserSecrets,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceMasterUserSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxAllocatedStorage': ?maxAllocatedStorage,
      'monitoringInterval': ?monitoringInterval,
      'monitoringRoleArn': ?monitoringRoleArn,
      'multiAz': ?multiAz,
      'multiTenant': ?multiTenant,
      'ncharCharacterSetName': ?ncharCharacterSetName,
      'networkType': ?networkType,
      'optionGroupName': ?optionGroupName,
      'parameterGroupName': ?parameterGroupName,
      'password': ?password,
      'passwordWo': ?passwordWo,
      'passwordWoVersion': ?passwordWoVersion,
      'performanceInsightsEnabled': ?performanceInsightsEnabled,
      'performanceInsightsKmsKeyId': ?performanceInsightsKmsKeyId,
      'performanceInsightsRetentionPeriod': ?performanceInsightsRetentionPeriod,
      'port': ?port,
      'publiclyAccessible': ?publiclyAccessible,
      'region': ?region,
      'replicaMode': ?replicaMode,
      'replicas': ?replicas,
      'replicateSourceDb': ?replicateSourceDb,
      'replicateSourceDbCluster': ?replicateSourceDbCluster,
      'resourceId': ?resourceId,
      'restoreToPointInTime':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceRestoreToPointInTime,
            Map<String, dynamic>
          >(restoreToPointInTime, (value) => value.toMap()),
      's3Import':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceS3Import,
            Map<String, dynamic>
          >(s3Import, (value) => value.toMap()),
      'skipFinalSnapshot': ?skipFinalSnapshot,
      'snapshotIdentifier': ?snapshotIdentifier,
      'status': ?status,
      'storageEncrypted': ?storageEncrypted,
      'storageThroughput': ?storageThroughput,
      'storageType': ?storageType,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timezone': ?timezone,
      'upgradeRolloutOrder': ?upgradeRolloutOrder,
      'upgradeStorageConfig': ?upgradeStorageConfig,
      'username': ?username,
      'vpcSecurityGroupIds': ?vpcSecurityGroupIds,
      'warningEventCategories': ?warningEventCategories,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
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
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      backupRetentionPeriod: pulumi.decodeOptionalInput(
        map['backupRetentionPeriod'],
        pulumi.decodeInt,
      ),
      backupTarget: pulumi.decodeOptionalInput(
        map['backupTarget'],
        pulumi.decodeString,
      ),
      backupWindow: pulumi.decodeOptionalInput(
        map['backupWindow'],
        pulumi.decodeString,
      ),
      blueGreenUpdate: pulumi.decodeOptionalObjectInput(
        map['blueGreenUpdate'],
        InstanceBlueGreenUpdate.fromMap,
      ),
      caCertIdentifier: pulumi.decodeOptionalInput(
        map['caCertIdentifier'],
        pulumi.decodeString,
      ),
      characterSetName: pulumi.decodeOptionalInput(
        map['characterSetName'],
        pulumi.decodeString,
      ),
      copyTagsToSnapshot: pulumi.decodeOptionalInput(
        map['copyTagsToSnapshot'],
        pulumi.decodeBool,
      ),
      customIamInstanceProfile: pulumi.decodeOptionalInput(
        map['customIamInstanceProfile'],
        pulumi.decodeString,
      ),
      customerOwnedIpEnabled: pulumi.decodeOptionalInput(
        map['customerOwnedIpEnabled'],
        pulumi.decodeBool,
      ),
      databaseInsightsMode: pulumi.decodeOptionalInput(
        map['databaseInsightsMode'],
        pulumi.decodeString,
      ),
      dbName: pulumi.decodeOptionalInput(map['dbName'], pulumi.decodeString),
      dbSubnetGroupName: pulumi.decodeOptionalInput(
        map['dbSubnetGroupName'],
        pulumi.decodeString,
      ),
      dedicatedLogVolume: pulumi.decodeOptionalInput(
        map['dedicatedLogVolume'],
        pulumi.decodeBool,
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
      domainAuthSecretArn: pulumi.decodeOptionalInput(
        map['domainAuthSecretArn'],
        pulumi.decodeString,
      ),
      domainDnsIps: pulumi.decodeOptionalInput(
        map['domainDnsIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      domainFqdn: pulumi.decodeOptionalInput(
        map['domainFqdn'],
        pulumi.decodeString,
      ),
      domainIamRoleName: pulumi.decodeOptionalInput(
        map['domainIamRoleName'],
        pulumi.decodeString,
      ),
      domainOu: pulumi.decodeOptionalInput(
        map['domainOu'],
        pulumi.decodeString,
      ),
      enabledCloudwatchLogsExports: pulumi.decodeOptionalInput(
        map['enabledCloudwatchLogsExports'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      engineLifecycleSupport: pulumi.decodeOptionalInput(
        map['engineLifecycleSupport'],
        pulumi.decodeString,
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
      hostedZoneId: pulumi.decodeOptionalInput(
        map['hostedZoneId'],
        pulumi.decodeString,
      ),
      iamDatabaseAuthenticationEnabled: pulumi.decodeOptionalInput(
        map['iamDatabaseAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeString,
      ),
      identifierPrefix: pulumi.decodeOptionalInput(
        map['identifierPrefix'],
        pulumi.decodeString,
      ),
      instanceClass: pulumi.decodeOptionalInput(
        map['instanceClass'],
        (value) => value,
      ),
      iops: pulumi.decodeOptionalInput(map['iops'], pulumi.decodeInt),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      latestRestorableTime: pulumi.decodeOptionalInput(
        map['latestRestorableTime'],
        pulumi.decodeString,
      ),
      licenseModel: pulumi.decodeOptionalInput(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      listenerEndpoints: pulumi.decodeOptionalInput(
        map['listenerEndpoints'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceListenerEndpoint.fromMap),
      ),
      maintenanceWindow: pulumi.decodeOptionalInput(
        map['maintenanceWindow'],
        pulumi.decodeString,
      ),
      manageMasterUserPassword: pulumi.decodeOptionalInput(
        map['manageMasterUserPassword'],
        pulumi.decodeBool,
      ),
      masterUserSecretKmsKeyId: pulumi.decodeOptionalInput(
        map['masterUserSecretKmsKeyId'],
        pulumi.decodeString,
      ),
      masterUserSecrets: pulumi.decodeOptionalInput(
        map['masterUserSecrets'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceMasterUserSecret.fromMap),
      ),
      maxAllocatedStorage: pulumi.decodeOptionalInput(
        map['maxAllocatedStorage'],
        pulumi.decodeInt,
      ),
      monitoringInterval: pulumi.decodeOptionalInput(
        map['monitoringInterval'],
        pulumi.decodeInt,
      ),
      monitoringRoleArn: pulumi.decodeOptionalInput(
        map['monitoringRoleArn'],
        pulumi.decodeString,
      ),
      multiAz: pulumi.decodeOptionalInput(map['multiAz'], pulumi.decodeBool),
      multiTenant: pulumi.decodeOptionalInput(
        map['multiTenant'],
        pulumi.decodeBool,
      ),
      ncharCharacterSetName: pulumi.decodeOptionalInput(
        map['ncharCharacterSetName'],
        pulumi.decodeString,
      ),
      networkType: pulumi.decodeOptionalInput(
        map['networkType'],
        pulumi.decodeString,
      ),
      optionGroupName: pulumi.decodeOptionalInput(
        map['optionGroupName'],
        pulumi.decodeString,
      ),
      parameterGroupName: pulumi.decodeOptionalInput(
        map['parameterGroupName'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      passwordWo: pulumi.decodeOptionalInput(
        map['passwordWo'],
        pulumi.decodeString,
      ),
      passwordWoVersion: pulumi.decodeOptionalInput(
        map['passwordWoVersion'],
        pulumi.decodeInt,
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
      publiclyAccessible: pulumi.decodeOptionalInput(
        map['publiclyAccessible'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicaMode: pulumi.decodeOptionalInput(
        map['replicaMode'],
        pulumi.decodeString,
      ),
      replicas: pulumi.decodeOptionalInput(
        map['replicas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      replicateSourceDb: pulumi.decodeOptionalInput(
        map['replicateSourceDb'],
        pulumi.decodeString,
      ),
      replicateSourceDbCluster: pulumi.decodeOptionalInput(
        map['replicateSourceDbCluster'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      restoreToPointInTime: pulumi.decodeOptionalObjectInput(
        map['restoreToPointInTime'],
        InstanceRestoreToPointInTime.fromMap,
      ),
      s3Import: pulumi.decodeOptionalObjectInput(
        map['s3Import'],
        InstanceS3Import.fromMap,
      ),
      skipFinalSnapshot: pulumi.decodeOptionalInput(
        map['skipFinalSnapshot'],
        pulumi.decodeBool,
      ),
      snapshotIdentifier: pulumi.decodeOptionalInput(
        map['snapshotIdentifier'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      storageEncrypted: pulumi.decodeOptionalInput(
        map['storageEncrypted'],
        pulumi.decodeBool,
      ),
      storageThroughput: pulumi.decodeOptionalInput(
        map['storageThroughput'],
        pulumi.decodeInt,
      ),
      storageType: pulumi.decodeOptionalInput(
        map['storageType'],
        (value) => value,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timezone: pulumi.decodeOptionalInput(
        map['timezone'],
        pulumi.decodeString,
      ),
      upgradeRolloutOrder: pulumi.decodeOptionalInput(
        map['upgradeRolloutOrder'],
        pulumi.decodeString,
      ),
      upgradeStorageConfig: pulumi.decodeOptionalInput(
        map['upgradeStorageConfig'],
        pulumi.decodeBool,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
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
