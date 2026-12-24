// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redshift_cluster_cluster_args_doc}
/// The set of arguments for Cluster.
/// {@endtemplate}
/// {@macro pulumi_redshift_cluster_cluster_args_doc}
class const ClusterArgs({
  /// If true , major version upgrades can be applied during the maintenance window to the Amazon Redshift engine that is running on the cluster. Default is `true`.
  final pulumi.Input<bool?>? allowVersionUpgrade,

  /// Specifies whether any cluster modifications are applied immediately, or during the next maintenance window. Default is `false`.
  final pulumi.Input<bool?>? applyImmediately,

  /// The value represents how the cluster is configured to use AQUA (Advanced Query Accelerator) after the cluster is restored.
  /// No longer supported by the AWS API.
  /// Always returns `auto`.
  final pulumi.Input<String?>? aquaConfigurationStatus,

  /// The number of days that automated snapshots are retained. If the value is 0, automated snapshots are disabled. Even if automated snapshots are disabled, you can still create manual snapshots when you want with create-cluster-snapshot. Default is 1.
  final pulumi.Input<int?>? automatedSnapshotRetentionPeriod,

  /// The EC2 Availability Zone (AZ) in which you want Amazon Redshift to provision the cluster. For example, if you have several EC2 instances running in a specific Availability Zone, then you might want the cluster to be provisioned in the same zone in order to decrease network latency. Can only be changed if `availabilityZoneRelocationEnabled` is `true`.
  final pulumi.Input<String?>? availabilityZone,

  /// If true, the cluster can be relocated to another availabity zone, either automatically by AWS or when requested. Default is `false`. Available for use on clusters from the RA3 instance family.
  final pulumi.Input<bool?>? availabilityZoneRelocationEnabled,

  /// The Cluster Identifier. Must be a lower case string.
  required final pulumi.Input<String> clusterIdentifier,

  /// The name of the parameter group to be associated with this cluster.
  final pulumi.Input<String?>? clusterParameterGroupName,

  /// Name of a cluster subnet group to be associated with this cluster. If this parameter is not provided the resulting cluster will be deployed outside VPC.
  final pulumi.Input<String?>? clusterSubnetGroupName,

  /// The cluster type to use. Either `single-node` or `multi-node`.
  final pulumi.Input<String?>? clusterType,

  /// The version of the Amazon Redshift engine software that you want to deploy on the cluster.
  /// The version selected runs on all the nodes in the cluster.
  final pulumi.Input<String?>? clusterVersion,

  /// The name of the first database to be created when the cluster is created.
  /// If you do not provide a name, Amazon Redshift will create a default database called `dev`.
  final pulumi.Input<String?>? databaseName,

  /// ARN for the IAM role that was set as default for the cluster when the cluster was created.
  final pulumi.Input<String?>? defaultIamRoleArn,

  /// The Elastic IP (EIP) address for the cluster.
  final pulumi.Input<String?>? elasticIp,

  /// If true , the data in the cluster is encrypted at rest.
  /// Default is `true`.
  final pulumi.Input<String?>? encrypted,

  /// If true , enhanced VPC routing is enabled.
  final pulumi.Input<bool?>? enhancedVpcRouting,

  /// The identifier of the final snapshot that is to be created immediately before deleting the cluster. If this parameter is provided, `skipFinalSnapshot` must be false.
  final pulumi.Input<String?>? finalSnapshotIdentifier,

  /// A list of IAM Role ARNs to associate with the cluster. A maximum of 50 (or 10 in ISO regions) can be associated with the cluster at any time.
  final pulumi.Input<List<String>?>? iamRoles,

  /// The ARN for the KMS encryption key. When specifying `kmsKeyId`, `encrypted` needs to be set to true.
  final pulumi.Input<String?>? kmsKeyId,

  /// The name of the maintenance track for the restored cluster. When you take a snapshot, the snapshot inherits the MaintenanceTrack value from the cluster. The snapshot might be on a different track than the cluster that was the source for the snapshot. For example, suppose that you take a snapshot of  a cluster that is on the current track and then change the cluster to be on the trailing track. In this case, the snapshot and the source cluster are on different tracks. Default value is `current`.
  final pulumi.Input<String?>? maintenanceTrackName,

  /// Whether to use AWS SecretsManager to manage the cluster admin credentials. Conflicts with `masterPassword` and `masterPasswordWo`. One of `masterPassword` or `manageMasterPassword` is required unless `snapshotIdentifier` is provided.
  final pulumi.Input<bool?>? manageMasterPassword,

  /// The default number of days to retain a manual snapshot. If the value is -1, the snapshot is retained indefinitely. This setting doesn't change the retention period of existing snapshots. Valid values are between `-1` and `3653`. Default value is `-1`.
  final pulumi.Input<int?>? manualSnapshotRetentionPeriod,

  /// Password for the master DB user. Conflicts with `manageMasterPassword` and `masterPasswordWo`. One of `masterPassword`, `masterPasswordWo` or `manageMasterPassword` is required unless `snapshotIdentifier` is provided. Note that this will show up in logs, and it will be stored in the state file. Password must contain at least 8 characters and contain at least one uppercase letter, one lowercase letter, and one number.
  final pulumi.Input<String?>? masterPassword,

  /// ID of the KMS key used to encrypt the cluster admin credentials secret.
  final pulumi.Input<String?>? masterPasswordSecretKmsKeyId,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Password for the master DB user. Conflicts with `manageMasterPassword` and `masterPassword`. One of `masterPasswordWo`, `masterPassword` or `manageMasterPassword` is required unless `snapshotIdentifier` is provided. Note that this may show up in logs. Password must contain at least 8 characters and contain at least one uppercase letter, one lowercase letter, and one number. If set, requires `masterPasswordWoVersion` to be set.
  final pulumi.Input<String?>? masterPasswordWo,

  /// Required when `masterPasswordWo` is set. Changing this value triggers an update to `masterPasswordWo`.
  final pulumi.Input<int?>? masterPasswordWoVersion,

  /// Username for the master DB user.
  final pulumi.Input<String?>? masterUsername,

  /// Specifies if the Redshift cluster is multi-AZ.
  final pulumi.Input<bool?>? multiAz,

  /// The node type to be provisioned for the cluster.
  required final pulumi.Input<String> nodeType,

  /// The number of compute nodes in the cluster. This parameter is required when the ClusterType parameter is specified as multi-node. Default is 1.
  final pulumi.Input<int?>? numberOfNodes,

  /// The AWS customer account used to create or copy the snapshot. Required if you are restoring a snapshot you do not own, optional if you own the snapshot.
  final pulumi.Input<String?>? ownerAccount,

  /// The port number on which the cluster accepts incoming connections. Valid values are between `1115` and `65535`.
  /// The cluster is accessible only via the JDBC and ODBC connection strings.
  /// Part of the connection string requires the port on which the cluster will listen for incoming connections.
  /// Default port is `5439`.
  final pulumi.Input<int?>? port,

  /// The weekly time range (in UTC) during which automated cluster maintenance can occur.
  /// Format: ddd:hh24:mi-ddd:hh24:mi
  final pulumi.Input<String?>? preferredMaintenanceWindow,

  /// If true, the cluster can be accessed from a public network. Default is `false`.
  final pulumi.Input<bool?>? publiclyAccessible,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Determines whether a final snapshot of the cluster is created before Amazon Redshift deletes the cluster. If true , a final cluster snapshot is not created. If false , a final cluster snapshot is created before the cluster is deleted. Default is false.
  final pulumi.Input<bool?>? skipFinalSnapshot,

  /// The ARN of the snapshot from which to create the new cluster. Conflicts with `snapshotIdentifier`.
  final pulumi.Input<String?>? snapshotArn,

  /// The name of the cluster the source snapshot was created from.
  final pulumi.Input<String?>? snapshotClusterIdentifier,

  /// The name of the snapshot from which to create the new cluster.  Conflicts with `snapshotArn`.
  final pulumi.Input<String?>? snapshotIdentifier,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  ///
  /// For more detailed documentation about each argument, refer to
  /// the [AWS official documentation](http://docs.aws.amazon.com/cli/latest/reference/redshift/index.html#cli-aws-redshift).
  final pulumi.Input<Map<String, String>?>? tags,

  /// List of VPC security groups to be associated with the cluster.
  final pulumi.Input<List<String>?>? vpcSecurityGroupIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowVersionUpgrade': ?allowVersionUpgrade,
      'applyImmediately': ?applyImmediately,
      'aquaConfigurationStatus': ?aquaConfigurationStatus,
      'automatedSnapshotRetentionPeriod': ?automatedSnapshotRetentionPeriod,
      'availabilityZone': ?availabilityZone,
      'availabilityZoneRelocationEnabled': ?availabilityZoneRelocationEnabled,
      'clusterIdentifier': clusterIdentifier,
      'clusterParameterGroupName': ?clusterParameterGroupName,
      'clusterSubnetGroupName': ?clusterSubnetGroupName,
      'clusterType': ?clusterType,
      'clusterVersion': ?clusterVersion,
      'databaseName': ?databaseName,
      'defaultIamRoleArn': ?defaultIamRoleArn,
      'elasticIp': ?elasticIp,
      'encrypted': ?encrypted,
      'enhancedVpcRouting': ?enhancedVpcRouting,
      'finalSnapshotIdentifier': ?finalSnapshotIdentifier,
      'iamRoles': ?iamRoles,
      'kmsKeyId': ?kmsKeyId,
      'maintenanceTrackName': ?maintenanceTrackName,
      'manageMasterPassword': ?manageMasterPassword,
      'manualSnapshotRetentionPeriod': ?manualSnapshotRetentionPeriod,
      'masterPassword': ?masterPassword,
      'masterPasswordSecretKmsKeyId': ?masterPasswordSecretKmsKeyId,
      'masterPasswordWo': ?masterPasswordWo,
      'masterPasswordWoVersion': ?masterPasswordWoVersion,
      'masterUsername': ?masterUsername,
      'multiAz': ?multiAz,
      'nodeType': nodeType,
      'numberOfNodes': ?numberOfNodes,
      'ownerAccount': ?ownerAccount,
      'port': ?port,
      'preferredMaintenanceWindow': ?preferredMaintenanceWindow,
      'publiclyAccessible': ?publiclyAccessible,
      'region': ?region,
      'skipFinalSnapshot': ?skipFinalSnapshot,
      'snapshotArn': ?snapshotArn,
      'snapshotClusterIdentifier': ?snapshotClusterIdentifier,
      'snapshotIdentifier': ?snapshotIdentifier,
      'tags': ?tags,
      'vpcSecurityGroupIds': ?vpcSecurityGroupIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowVersionUpgrade: pulumi.decodeOptionalInput(
        map['allowVersionUpgrade'],
        pulumi.decodeBool,
      ),
      applyImmediately: pulumi.decodeOptionalInput(
        map['applyImmediately'],
        pulumi.decodeBool,
      ),
      aquaConfigurationStatus: pulumi.decodeOptionalInput(
        map['aquaConfigurationStatus'],
        pulumi.decodeString,
      ),
      automatedSnapshotRetentionPeriod: pulumi.decodeOptionalInput(
        map['automatedSnapshotRetentionPeriod'],
        pulumi.decodeInt,
      ),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      availabilityZoneRelocationEnabled: pulumi.decodeOptionalInput(
        map['availabilityZoneRelocationEnabled'],
        pulumi.decodeBool,
      ),
      clusterIdentifier: pulumi.decodeInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      clusterParameterGroupName: pulumi.decodeOptionalInput(
        map['clusterParameterGroupName'],
        pulumi.decodeString,
      ),
      clusterSubnetGroupName: pulumi.decodeOptionalInput(
        map['clusterSubnetGroupName'],
        pulumi.decodeString,
      ),
      clusterType: pulumi.decodeOptionalInput(
        map['clusterType'],
        pulumi.decodeString,
      ),
      clusterVersion: pulumi.decodeOptionalInput(
        map['clusterVersion'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      defaultIamRoleArn: pulumi.decodeOptionalInput(
        map['defaultIamRoleArn'],
        pulumi.decodeString,
      ),
      elasticIp: pulumi.decodeOptionalInput(
        map['elasticIp'],
        pulumi.decodeString,
      ),
      encrypted: pulumi.decodeOptionalInput(
        map['encrypted'],
        pulumi.decodeString,
      ),
      enhancedVpcRouting: pulumi.decodeOptionalInput(
        map['enhancedVpcRouting'],
        pulumi.decodeBool,
      ),
      finalSnapshotIdentifier: pulumi.decodeOptionalInput(
        map['finalSnapshotIdentifier'],
        pulumi.decodeString,
      ),
      iamRoles: pulumi.decodeOptionalInput(
        map['iamRoles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      maintenanceTrackName: pulumi.decodeOptionalInput(
        map['maintenanceTrackName'],
        pulumi.decodeString,
      ),
      manageMasterPassword: pulumi.decodeOptionalInput(
        map['manageMasterPassword'],
        pulumi.decodeBool,
      ),
      manualSnapshotRetentionPeriod: pulumi.decodeOptionalInput(
        map['manualSnapshotRetentionPeriod'],
        pulumi.decodeInt,
      ),
      masterPassword: pulumi.decodeOptionalInput(
        map['masterPassword'],
        pulumi.decodeString,
      ),
      masterPasswordSecretKmsKeyId: pulumi.decodeOptionalInput(
        map['masterPasswordSecretKmsKeyId'],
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
      masterUsername: pulumi.decodeOptionalInput(
        map['masterUsername'],
        pulumi.decodeString,
      ),
      multiAz: pulumi.decodeOptionalInput(map['multiAz'], pulumi.decodeBool),
      nodeType: pulumi.decodeInput(map['nodeType'], pulumi.decodeString),
      numberOfNodes: pulumi.decodeOptionalInput(
        map['numberOfNodes'],
        pulumi.decodeInt,
      ),
      ownerAccount: pulumi.decodeOptionalInput(
        map['ownerAccount'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      preferredMaintenanceWindow: pulumi.decodeOptionalInput(
        map['preferredMaintenanceWindow'],
        pulumi.decodeString,
      ),
      publiclyAccessible: pulumi.decodeOptionalInput(
        map['publiclyAccessible'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      skipFinalSnapshot: pulumi.decodeOptionalInput(
        map['skipFinalSnapshot'],
        pulumi.decodeBool,
      ),
      snapshotArn: pulumi.decodeOptionalInput(
        map['snapshotArn'],
        pulumi.decodeString,
      ),
      snapshotClusterIdentifier: pulumi.decodeOptionalInput(
        map['snapshotClusterIdentifier'],
        pulumi.decodeString,
      ),
      snapshotIdentifier: pulumi.decodeOptionalInput(
        map['snapshotIdentifier'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcSecurityGroupIds: pulumi.decodeOptionalInput(
        map['vpcSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
