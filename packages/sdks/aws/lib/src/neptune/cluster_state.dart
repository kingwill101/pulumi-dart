// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_serverless_v2_scaling_configuration.dart';

/// Input properties used for looking up and filtering Cluster resources.
class const ClusterState({
  /// Whether upgrades between different major versions are allowed. You must set it to `true` when providing an `engineVersion` parameter that uses a different major version than the DB cluster's current version. Default is `false`.
  final pulumi.Input<bool?>? allowMajorVersionUpgrade,

  /// Whether any cluster modifications are applied immediately, or during the next maintenance window. Default is `false`.
  final pulumi.Input<bool?>? applyImmediately,

  /// Neptune Cluster ARN
  final pulumi.Input<String?>? arn,

  /// List of EC2 Availability Zones that instances in the Neptune cluster can be created in.
  final pulumi.Input<List<String>?>? availabilityZones,

  /// Days to retain backups for. Default `1`
  final pulumi.Input<int?>? backupRetentionPeriod,

  /// Cluster identifier. If omitted, Terraform will assign a random, unique identifier.
  final pulumi.Input<String?>? clusterIdentifier,

  /// Creates a unique cluster identifier beginning with the specified prefix. Conflicts with `clusterIdentifier`.
  final pulumi.Input<String?>? clusterIdentifierPrefix,

  /// List of Neptune Instances that are a part of this cluster
  final pulumi.Input<List<String>?>? clusterMembers,

  /// Neptune Cluster Resource ID
  final pulumi.Input<String?>? clusterResourceId,

  /// If set to true, tags are copied to any snapshot of the DB cluster that is created.
  final pulumi.Input<bool?>? copyTagsToSnapshot,

  /// Value that indicates whether the DB cluster has deletion protection enabled.The database can't be deleted when deletion protection is enabled. By default, deletion protection is disabled.
  final pulumi.Input<bool?>? deletionProtection,

  /// List of the log types this DB cluster is configured to export to CloudWatch Logs. Currently only supports `audit` and `slowquery`.
  final pulumi.Input<List<String>?>? enableCloudwatchLogsExports,

  /// DNS address of the Neptune instance
  final pulumi.Input<String?>? endpoint,

  /// Name of the database engine to be used for this Neptune cluster. Defaults to `neptune`.
  final pulumi.Input<String?>? engine,

  /// Database engine version.
  final pulumi.Input<String?>? engineVersion,

  /// Name of your final Neptune snapshot when this Neptune cluster is deleted. If omitted, no final snapshot will be made.
  final pulumi.Input<String?>? finalSnapshotIdentifier,

  /// Global cluster identifier specified on `aws.neptune.GlobalCluster`.
  final pulumi.Input<String?>? globalClusterIdentifier,

  /// Route53 Hosted Zone ID of the endpoint
  final pulumi.Input<String?>? hostedZoneId,

  /// Whether or not mappings of AWS Identity and Access Management (IAM) accounts to database accounts is enabled.
  final pulumi.Input<bool?>? iamDatabaseAuthenticationEnabled,

  /// List of ARNs for the IAM roles to associate to the Neptune Cluster.
  final pulumi.Input<List<String>?>? iamRoles,

  /// ARN for the KMS encryption key. When specifying `kmsKeyArn`, `storageEncrypted` needs to be set to true.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Cluster parameter group to associate with the cluster.
  final pulumi.Input<String?>? neptuneClusterParameterGroupName,

  /// Name of DB parameter group to apply to all instances in the cluster. When upgrading, AWS does not return this value, so do not reference it in other arguments—either leave it unset, configure each instance directly, or ensure it matches the `engineVersion`.
  final pulumi.Input<String?>? neptuneInstanceParameterGroupName,

  /// Neptune subnet group to associate with this Neptune instance.
  final pulumi.Input<String?>? neptuneSubnetGroupName,

  /// Network type of the Neptune cluster. Valid values: `IPV4`, `DUAL`. Default: `IPV4`. Specifying `DUAL` enables dual-stack IPv4/IPv6 connectivity. The Neptune DB subnet group associated with the cluster must be backed by IPv6-capable subnets. See the [Neptune dual-stack documentation](https://docs.aws.amazon.com/neptune/latest/userguide/neptune-dualstack-db-cluster.html) for prerequisites.
  final pulumi.Input<String?>? networkType,

  /// Port on which the Neptune accepts connections. Default is `8182`.
  final pulumi.Input<int?>? port,

  /// Daily time range during which automated backups are created if automated backups are enabled using the BackupRetentionPeriod parameter. Time in UTC. Default: A 30-minute window selected at random from an 8-hour block of time per regionE.g., 04:00-09:00
  final pulumi.Input<String?>? preferredBackupWindow,

  /// Weekly time range during which system maintenance can occur, in (UTC) e.g., wed:04:00-wed:04:30
  final pulumi.Input<String?>? preferredMaintenanceWindow,

  /// Read-only endpoint for the Neptune cluster, automatically load-balanced across replicas
  final pulumi.Input<String?>? readerEndpoint,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of a source Neptune cluster or Neptune instance if this Neptune cluster is to be created as a Read Replica.
  final pulumi.Input<String?>? replicationSourceIdentifier,

  /// If set, create the Neptune cluster as a serverless one. See `serverlessV2ScalingConfiguration` Block below.
  final pulumi.Input<ClusterServerlessV2ScalingConfiguration?>?
  serverlessV2ScalingConfiguration,

  /// Whether a final Neptune snapshot is created before the Neptune cluster is deleted. If true is specified, no Neptune snapshot is created. If false is specified, a Neptune snapshot is created before the Neptune cluster is deleted, using the value from `finalSnapshotIdentifier`. Default is `false`.
  final pulumi.Input<bool?>? skipFinalSnapshot,

  /// Whether or not to create this cluster from a snapshot. You can use either the name or ARN when specifying a Neptune cluster snapshot, or the ARN when specifying a Neptune snapshot. Automated snapshots **should not** be used for this attribute, unless from a different cluster. Automated snapshots are deleted as part of cluster destruction when the resource is replaced.
  final pulumi.Input<String?>? snapshotIdentifier,

  /// Whether the Neptune cluster is encrypted. The default is `false` if not specified.
  final pulumi.Input<bool?>? storageEncrypted,

  /// Storage type associated with the cluster `standard/iopt1`. Default: `standard`.
  final pulumi.Input<String?>? storageType,

  /// Map of tags to assign to the Neptune cluster. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// List of VPC security groups to associate with the Cluster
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
      'copyTagsToSnapshot': ?copyTagsToSnapshot,
      'deletionProtection': ?deletionProtection,
      'enableCloudwatchLogsExports': ?enableCloudwatchLogsExports,
      'endpoint': ?endpoint,
      'engine': ?engine,
      'engineVersion': ?engineVersion,
      'finalSnapshotIdentifier': ?finalSnapshotIdentifier,
      'globalClusterIdentifier': ?globalClusterIdentifier,
      'hostedZoneId': ?hostedZoneId,
      'iamDatabaseAuthenticationEnabled': ?iamDatabaseAuthenticationEnabled,
      'iamRoles': ?iamRoles,
      'kmsKeyArn': ?kmsKeyArn,
      'neptuneClusterParameterGroupName': ?neptuneClusterParameterGroupName,
      'neptuneInstanceParameterGroupName': ?neptuneInstanceParameterGroupName,
      'neptuneSubnetGroupName': ?neptuneSubnetGroupName,
      'networkType': ?networkType,
      'port': ?port,
      'preferredBackupWindow': ?preferredBackupWindow,
      'preferredMaintenanceWindow': ?preferredMaintenanceWindow,
      'readerEndpoint': ?readerEndpoint,
      'region': ?region,
      'replicationSourceIdentifier': ?replicationSourceIdentifier,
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
      copyTagsToSnapshot: pulumi.decodeOptionalInput(
        map['copyTagsToSnapshot'],
        pulumi.decodeBool,
      ),
      deletionProtection: pulumi.decodeOptionalInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      enableCloudwatchLogsExports: pulumi.decodeOptionalInput(
        map['enableCloudwatchLogsExports'],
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
      iamDatabaseAuthenticationEnabled: pulumi.decodeOptionalInput(
        map['iamDatabaseAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      iamRoles: pulumi.decodeOptionalInput(
        map['iamRoles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      neptuneClusterParameterGroupName: pulumi.decodeOptionalInput(
        map['neptuneClusterParameterGroupName'],
        pulumi.decodeString,
      ),
      neptuneInstanceParameterGroupName: pulumi.decodeOptionalInput(
        map['neptuneInstanceParameterGroupName'],
        pulumi.decodeString,
      ),
      neptuneSubnetGroupName: pulumi.decodeOptionalInput(
        map['neptuneSubnetGroupName'],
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
      replicationSourceIdentifier: pulumi.decodeOptionalInput(
        map['replicationSourceIdentifier'],
        pulumi.decodeString,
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
