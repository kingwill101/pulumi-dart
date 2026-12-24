// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_master_user_secret.dart';
import 'cluster_restore_to_point_in_time.dart';
import 'cluster_serverless_v2_scaling_configuration.dart';

/// Input properties used for looking up and filtering Cluster resources.
class const ClusterState({
  /// A value that indicates whether major version upgrades are allowed. Constraints: You must allow major version upgrades when specifying a value for the EngineVersion parameter that is a different major version than the DB cluster's current version.
  final pulumi.Input<bool?>? allowMajorVersionUpgrade,

  /// Specifies whether any cluster modifications
  /// are applied immediately, or during the next maintenance window. Default is
  /// `false`.
  final pulumi.Input<bool?>? applyImmediately,

  /// ARN of cluster
  final pulumi.Input<String?>? arn,

  /// A list of EC2 Availability Zones that instances in the DB cluster can be created in.
  /// DocumentDB automatically assigns 3 AZs if less than 3 AZs are configured, which will show as a difference requiring resource recreation next pulumi up.
  /// We recommend specifying 3 AZs or using the `lifecycle` configuration block `ignoreChanges` argument if necessary.
  /// At most 3 AZs can be configured.
  /// **Note:** Do not set `availabilityZones` to the output of a data source such as `aws.getAvailabilityZones`, as this may be subject to change (for example, when a new AZ is added to a Region). Because changing `availabilityZones` forces replacement, any change to the set of values will plan to destroy and recreate the cluster. Always use an explicit, static list of AZs.
  final pulumi.Input<List<String>?>? availabilityZones,

  /// The days to retain backups for. Default `1`
  final pulumi.Input<int?>? backupRetentionPeriod,

  /// The cluster identifier. If omitted, the provider will assign a random, unique identifier.
  final pulumi.Input<String?>? clusterIdentifier,

  /// Creates a unique cluster identifier beginning with the specified prefix. Conflicts with `clusterIdentifier`.
  final pulumi.Input<String?>? clusterIdentifierPrefix,

  /// List of DocumentDB Instances that are a part of this cluster
  final pulumi.Input<List<String>?>? clusterMembers,

  /// The DocumentDB Cluster Resource ID
  final pulumi.Input<String?>? clusterResourceId,

  /// A cluster parameter group to associate with the cluster.
  final pulumi.Input<String?>? dbClusterParameterGroupName,

  /// A DB subnet group to associate with this DB instance.
  final pulumi.Input<String?>? dbSubnetGroupName,

  /// A boolean value that indicates whether the DB cluster has deletion protection enabled. The database can't be deleted when deletion protection is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? deletionProtection,

  /// List of log types to export to CloudWatch. If omitted, no logs will be exported.
  /// The following log types are supported: `audit`, `profiler`.
  final pulumi.Input<List<String>?>? enabledCloudwatchLogsExports,

  /// The DNS address of the DocumentDB instance
  final pulumi.Input<String?>? endpoint,

  /// The name of the database engine to be used for this DB cluster. Defaults to `docdb`. Valid values: `docdb`.
  final pulumi.Input<String?>? engine,

  /// The database engine version. Updating this argument results in an outage.
  final pulumi.Input<String?>? engineVersion,

  /// The name of your final DB snapshot when this DB cluster is deleted. If omitted, no final snapshot will be made.
  final pulumi.Input<String?>? finalSnapshotIdentifier,

  /// The global cluster identifier specified on `aws.docdb.GlobalCluster`.
  final pulumi.Input<String?>? globalClusterIdentifier,

  /// The Route53 Hosted Zone ID of the endpoint
  final pulumi.Input<String?>? hostedZoneId,

  /// The ARN for the KMS encryption key. When specifying `kmsKeyId`, `storageEncrypted` needs to be set to true.
  final pulumi.Input<String?>? kmsKeyId,

  /// Set to `true` to allow Amazon DocumentDB to manage the master user password in AWS Secrets Manager. Cannot be set if `masterPassword` or `masterPasswordWo` is provided.
  final pulumi.Input<bool?>? manageMasterUserPassword,

  /// Password for the master DB user. Note that this may show up in logs, and it will be stored in the state file. Please refer to the DocumentDB Naming Constraints. Conflicts with `masterPasswordWo` and `manageMasterUserPassword`.
  final pulumi.Input<String?>? masterPassword,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Password for the master DB user. Note that this will show up in logs. Please refer to the DocumentDB Naming Constraints. Conflicts with `masterPassword` and `manageMasterUserPassword`. If set, requires `masterPasswordWoVersion` to be set.
  final pulumi.Input<String?>? masterPasswordWo,

  /// Required when `masterPasswordWo` is set. Changing this value triggers an update to `masterPasswordWo`.
  final pulumi.Input<int?>? masterPasswordWoVersion,
  final pulumi.Input<List<ClusterMasterUserSecret>?>? masterUserSecrets,

  /// Username for the master DB user.
  final pulumi.Input<String?>? masterUsername,

  /// The network type of the DB cluster (`IPV4` or `DUAL`).
  final pulumi.Input<String?>? networkType,

  /// The port on which the DB accepts connections
  final pulumi.Input<int?>? port,

  /// The daily time range during which automated backups are created if automated backups are enabled using the BackupRetentionPeriod parameter.Time in UTC
  /// Default: A 30-minute window selected at random from an 8-hour block of time per regionE.g., 04:00-09:00
  final pulumi.Input<String?>? preferredBackupWindow,

  /// The weekly time range during which system maintenance can occur, in (UTC) e.g., wed:04:00-wed:04:30
  final pulumi.Input<String?>? preferredMaintenanceWindow,

  /// A read-only endpoint for the DocumentDB cluster, automatically load-balanced across replicas
  final pulumi.Input<String?>? readerEndpoint,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A configuration block for restoring a DB instance to an arbitrary point in time. Requires the `identifier` argument to be set with the name of the new DB instance to be created. See Restore To Point In Time below for details.
  final pulumi.Input<ClusterRestoreToPointInTime?>? restoreToPointInTime,

  /// Scaling configuration of an Amazon DocumentDB Serverless cluster. See Serverless V2 Scaling Configuration below for details.
  final pulumi.Input<ClusterServerlessV2ScalingConfiguration?>?
  serverlessV2ScalingConfiguration,

  /// Determines whether a final DB snapshot is created before the DB cluster is deleted. If true is specified, no DB snapshot is created. If false is specified, a DB snapshot is created before the DB cluster is deleted, using the value from `finalSnapshotIdentifier`. Default is `false`.
  final pulumi.Input<bool?>? skipFinalSnapshot,

  /// Specifies whether or not to create this cluster from a snapshot. You can use either the name or ARN when specifying a DB cluster snapshot, or the ARN when specifying a DB snapshot. Automated snapshots **should not** be used for this attribute, unless from a different cluster. Automated snapshots are deleted as part of cluster destruction when the resource is replaced.
  final pulumi.Input<String?>? snapshotIdentifier,

  /// Specifies whether the DB cluster is encrypted. The default is `false`.
  final pulumi.Input<bool?>? storageEncrypted,

  /// The storage type to associate with the DB cluster. Valid values: `standard`, `iopt1`.
  final pulumi.Input<String?>? storageType,

  /// A map of tags to assign to the DB cluster. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// List of VPC security groups to associate
  /// with the Cluster
  ///
  /// For more detailed documentation about each argument, refer to
  /// the [AWS official documentation](https://docs.aws.amazon.com/cli/latest/reference/docdb/create-db-cluster.html).
  final pulumi.Input<List<String>?>? vpcSecurityGroupIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowMajorVersionUpgrade': ?allowMajorVersionUpgrade,
      'applyImmediately': ?applyImmediately,
      'arn': ?arn,
      'availabilityZones': ?availabilityZones,
      'backupRetentionPeriod': ?backupRetentionPeriod,
      'clusterIdentifier': ?clusterIdentifier,
      'clusterIdentifierPrefix': ?clusterIdentifierPrefix,
      'clusterMembers': ?clusterMembers,
      'clusterResourceId': ?clusterResourceId,
      'dbClusterParameterGroupName': ?dbClusterParameterGroupName,
      'dbSubnetGroupName': ?dbSubnetGroupName,
      'deletionProtection': ?deletionProtection,
      'enabledCloudwatchLogsExports': ?enabledCloudwatchLogsExports,
      'endpoint': ?endpoint,
      'engine': ?engine,
      'engineVersion': ?engineVersion,
      'finalSnapshotIdentifier': ?finalSnapshotIdentifier,
      'globalClusterIdentifier': ?globalClusterIdentifier,
      'hostedZoneId': ?hostedZoneId,
      'kmsKeyId': ?kmsKeyId,
      'manageMasterUserPassword': ?manageMasterUserPassword,
      'masterPassword': ?masterPassword,
      'masterPasswordWo': ?masterPasswordWo,
      'masterPasswordWoVersion': ?masterPasswordWoVersion,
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
      'networkType': ?networkType,
      'port': ?port,
      'preferredBackupWindow': ?preferredBackupWindow,
      'preferredMaintenanceWindow': ?preferredMaintenanceWindow,
      'readerEndpoint': ?readerEndpoint,
      'region': ?region,
      'restoreToPointInTime':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterRestoreToPointInTime,
            Map<String, dynamic>
          >(restoreToPointInTime, (value) => value.toMap()),
      'serverlessV2ScalingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterServerlessV2ScalingConfiguration,
            Map<String, dynamic>
          >(serverlessV2ScalingConfiguration, (value) => value.toMap()),
      'skipFinalSnapshot': ?skipFinalSnapshot,
      'snapshotIdentifier': ?snapshotIdentifier,
      'storageEncrypted': ?storageEncrypted,
      'storageType': ?storageType,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcSecurityGroupIds': ?vpcSecurityGroupIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowMajorVersionUpgrade: pulumi.decodeOptionalInput(
        map['allowMajorVersionUpgrade'],
        pulumi.decodeBool,
      ),
      applyImmediately: pulumi.decodeOptionalInput(
        map['applyImmediately'],
        pulumi.decodeBool,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      availabilityZones: pulumi.decodeOptionalInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      backupRetentionPeriod: pulumi.decodeOptionalInput(
        map['backupRetentionPeriod'],
        pulumi.decodeInt,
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
      dbClusterParameterGroupName: pulumi.decodeOptionalInput(
        map['dbClusterParameterGroupName'],
        pulumi.decodeString,
      ),
      dbSubnetGroupName: pulumi.decodeOptionalInput(
        map['dbSubnetGroupName'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptionalInput(
        map['deletionProtection'],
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
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      engineVersion: pulumi.decodeOptionalInput(
        map['engineVersion'],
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
      masterUserSecrets: pulumi.decodeOptionalInput(
        map['masterUserSecrets'],
        (value) =>
            pulumi.decodeObjectList(value, ClusterMasterUserSecret.fromMap),
      ),
      masterUsername: pulumi.decodeOptionalInput(
        map['masterUsername'],
        pulumi.decodeString,
      ),
      networkType: pulumi.decodeOptionalInput(
        map['networkType'],
        pulumi.decodeString,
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
      readerEndpoint: pulumi.decodeOptionalInput(
        map['readerEndpoint'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      restoreToPointInTime: pulumi.decodeOptionalObjectInput(
        map['restoreToPointInTime'],
        ClusterRestoreToPointInTime.fromMap,
      ),
      serverlessV2ScalingConfiguration: pulumi.decodeOptionalObjectInput(
        map['serverlessV2ScalingConfiguration'],
        ClusterServerlessV2ScalingConfiguration.fromMap,
      ),
      skipFinalSnapshot: pulumi.decodeOptionalInput(
        map['skipFinalSnapshot'],
        pulumi.decodeBool,
      ),
      snapshotIdentifier: pulumi.decodeOptionalInput(
        map['snapshotIdentifier'],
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
      vpcSecurityGroupIds: pulumi.decodeOptionalInput(
        map['vpcSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
