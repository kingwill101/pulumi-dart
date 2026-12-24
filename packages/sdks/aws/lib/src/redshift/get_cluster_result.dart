// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_cluster_node.dart';

/// Result data returned by getCluster.
class const GetClusterResult({
  /// Whether major version upgrades can be applied during maintenance period
  final bool? allowVersionUpgrade,

  /// The value represents how the cluster is configured to use AQUA.
  final String? aquaConfigurationStatus,

  /// ARN of cluster.
  final String? arn,

  /// The backup retention period
  final int? automatedSnapshotRetentionPeriod,

  /// Availability zone of the cluster
  final String? availabilityZone,

  /// Indicates whether the cluster is able to be relocated to another availability zone.
  final bool? availabilityZoneRelocationEnabled,

  /// Name of the S3 bucket where the log files are to be stored
  final String? bucketName,

  /// Cluster identifier
  final String? clusterIdentifier,

  /// Namespace ARN of the cluster
  final String? clusterNamespaceArn,

  /// Nodes in the cluster. Cluster node blocks are documented below
  final List<GetClusterClusterNode>? clusterNodes,

  /// The name of the parameter group to be associated with this cluster
  final String? clusterParameterGroupName,

  /// Public key for the cluster
  final String? clusterPublicKey,

  /// The cluster revision number
  final String? clusterRevisionNumber,

  /// The name of a cluster subnet group to be associated with this cluster
  final String? clusterSubnetGroupName,

  /// Cluster type
  final String? clusterType,
  final String? clusterVersion,

  /// Name of the default database in the cluster
  final String? databaseName,

  /// The ARN for the IAM role that was set as default for the cluster when the cluster was created.
  final String? defaultIamRoleArn,

  /// Elastic IP of the cluster
  final String? elasticIp,

  /// Whether cluster logging is enabled
  final bool? enableLogging,

  /// Whether the cluster data is encrypted
  final bool? encrypted,

  /// Cluster endpoint
  final String? endpoint,

  /// Whether enhanced VPC routing is enabled
  final bool? enhancedVpcRouting,

  /// IAM roles associated to the cluster
  final List<String>? iamRoles,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// KMS encryption key associated to the cluster
  final String? kmsKeyId,

  /// The log destination type.
  final String? logDestinationType,

  /// Collection of exported log types. Log types include the connection log, user log and user activity log.
  final List<String>? logExports,

  /// The name of the maintenance track for the restored cluster.
  final String? maintenanceTrackName,

  /// (Optional)  The default number of days to retain a manual snapshot.
  final int? manualSnapshotRetentionPeriod,

  /// Username for the master DB user
  final String? masterUsername,

  /// If the cluster is a Multi-AZ deployment
  final bool? multiAz,

  /// Cluster node type
  final String? nodeType,

  /// Number of nodes in the cluster
  final int? numberOfNodes,

  /// Port the cluster responds on
  final int? port,

  /// The maintenance window
  final String? preferredMaintenanceWindow,

  /// Whether the cluster is publicly accessible
  final bool? publiclyAccessible,
  final String? region,

  /// Folder inside the S3 bucket where the log files are stored
  final String? s3KeyPrefix,

  /// Tags associated to the cluster
  final Map<String, String>? tags,

  /// VPC ID associated with the cluster
  final String? vpcId,

  /// The VPC security group IDs associated with the cluster
  final List<String>? vpcSecurityGroupIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowVersionUpgrade': ?allowVersionUpgrade,
      'aquaConfigurationStatus': ?aquaConfigurationStatus,
      'arn': ?arn,
      'automatedSnapshotRetentionPeriod': ?automatedSnapshotRetentionPeriod,
      'availabilityZone': ?availabilityZone,
      'availabilityZoneRelocationEnabled': ?availabilityZoneRelocationEnabled,
      'bucketName': ?bucketName,
      'clusterIdentifier': ?clusterIdentifier,
      'clusterNamespaceArn': ?clusterNamespaceArn,
      'clusterNodes': ?switch (clusterNodes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetClusterClusterNode, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'clusterParameterGroupName': ?clusterParameterGroupName,
      'clusterPublicKey': ?clusterPublicKey,
      'clusterRevisionNumber': ?clusterRevisionNumber,
      'clusterSubnetGroupName': ?clusterSubnetGroupName,
      'clusterType': ?clusterType,
      'clusterVersion': ?clusterVersion,
      'databaseName': ?databaseName,
      'defaultIamRoleArn': ?defaultIamRoleArn,
      'elasticIp': ?elasticIp,
      'enableLogging': ?enableLogging,
      'encrypted': ?encrypted,
      'endpoint': ?endpoint,
      'enhancedVpcRouting': ?enhancedVpcRouting,
      'iamRoles': ?iamRoles,
      'id': ?id,
      'kmsKeyId': ?kmsKeyId,
      'logDestinationType': ?logDestinationType,
      'logExports': ?logExports,
      'maintenanceTrackName': ?maintenanceTrackName,
      'manualSnapshotRetentionPeriod': ?manualSnapshotRetentionPeriod,
      'masterUsername': ?masterUsername,
      'multiAz': ?multiAz,
      'nodeType': ?nodeType,
      'numberOfNodes': ?numberOfNodes,
      'port': ?port,
      'preferredMaintenanceWindow': ?preferredMaintenanceWindow,
      'publiclyAccessible': ?publiclyAccessible,
      'region': ?region,
      's3KeyPrefix': ?s3KeyPrefix,
      'tags': ?tags,
      'vpcId': ?vpcId,
      'vpcSecurityGroupIds': ?vpcSecurityGroupIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowVersionUpgrade: pulumi.decodeOptional(
        map['allowVersionUpgrade'],
        pulumi.decodeBool,
      ),
      aquaConfigurationStatus: pulumi.decodeOptional(
        map['aquaConfigurationStatus'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      automatedSnapshotRetentionPeriod: pulumi.decodeOptional(
        map['automatedSnapshotRetentionPeriod'],
        pulumi.decodeInt,
      ),
      availabilityZone: pulumi.decodeOptional(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      availabilityZoneRelocationEnabled: pulumi.decodeOptional(
        map['availabilityZoneRelocationEnabled'],
        pulumi.decodeBool,
      ),
      bucketName: pulumi.decodeOptional(map['bucketName'], pulumi.decodeString),
      clusterIdentifier: pulumi.decodeOptional(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      clusterNamespaceArn: pulumi.decodeOptional(
        map['clusterNamespaceArn'],
        pulumi.decodeString,
      ),
      clusterNodes: pulumi.decodeOptional(
        map['clusterNodes'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterClusterNode.fromMap),
      ),
      clusterParameterGroupName: pulumi.decodeOptional(
        map['clusterParameterGroupName'],
        pulumi.decodeString,
      ),
      clusterPublicKey: pulumi.decodeOptional(
        map['clusterPublicKey'],
        pulumi.decodeString,
      ),
      clusterRevisionNumber: pulumi.decodeOptional(
        map['clusterRevisionNumber'],
        pulumi.decodeString,
      ),
      clusterSubnetGroupName: pulumi.decodeOptional(
        map['clusterSubnetGroupName'],
        pulumi.decodeString,
      ),
      clusterType: pulumi.decodeOptional(
        map['clusterType'],
        pulumi.decodeString,
      ),
      clusterVersion: pulumi.decodeOptional(
        map['clusterVersion'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptional(
        map['databaseName'],
        pulumi.decodeString,
      ),
      defaultIamRoleArn: pulumi.decodeOptional(
        map['defaultIamRoleArn'],
        pulumi.decodeString,
      ),
      elasticIp: pulumi.decodeOptional(map['elasticIp'], pulumi.decodeString),
      enableLogging: pulumi.decodeOptional(
        map['enableLogging'],
        pulumi.decodeBool,
      ),
      encrypted: pulumi.decodeOptional(map['encrypted'], pulumi.decodeBool),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      enhancedVpcRouting: pulumi.decodeOptional(
        map['enhancedVpcRouting'],
        pulumi.decodeBool,
      ),
      iamRoles: pulumi.decodeOptional(
        map['iamRoles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      logDestinationType: pulumi.decodeOptional(
        map['logDestinationType'],
        pulumi.decodeString,
      ),
      logExports: pulumi.decodeOptional(
        map['logExports'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maintenanceTrackName: pulumi.decodeOptional(
        map['maintenanceTrackName'],
        pulumi.decodeString,
      ),
      manualSnapshotRetentionPeriod: pulumi.decodeOptional(
        map['manualSnapshotRetentionPeriod'],
        pulumi.decodeInt,
      ),
      masterUsername: pulumi.decodeOptional(
        map['masterUsername'],
        pulumi.decodeString,
      ),
      multiAz: pulumi.decodeOptional(map['multiAz'], pulumi.decodeBool),
      nodeType: pulumi.decodeOptional(map['nodeType'], pulumi.decodeString),
      numberOfNodes: pulumi.decodeOptional(
        map['numberOfNodes'],
        pulumi.decodeInt,
      ),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      preferredMaintenanceWindow: pulumi.decodeOptional(
        map['preferredMaintenanceWindow'],
        pulumi.decodeString,
      ),
      publiclyAccessible: pulumi.decodeOptional(
        map['publiclyAccessible'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      s3KeyPrefix: pulumi.decodeOptional(
        map['s3KeyPrefix'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
      vpcSecurityGroupIds: pulumi.decodeOptional(
        map['vpcSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
