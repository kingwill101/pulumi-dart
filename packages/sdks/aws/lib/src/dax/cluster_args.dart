// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_server_side_encryption.dart';

/// {@template pulumi_dax_cluster_cluster_args_doc}
/// The set of arguments for Cluster.
/// {@endtemplate}
/// {@macro pulumi_dax_cluster_cluster_args_doc}
class const ClusterArgs({
  /// List of Availability Zones in which the
  /// nodes will be created
  final pulumi.Input<List<String>?>? availabilityZones,

  /// The type of encryption the
  /// cluster's endpoint should support. Valid values are: `NONE` and `TLS`.
  /// Default value is `NONE`.
  final pulumi.Input<String?>? clusterEndpointEncryptionType,

  /// Group identifier. DAX converts this name to
  /// lowercase
  required final pulumi.Input<String> clusterName,

  /// Description for the cluster
  final pulumi.Input<String?>? description,

  /// Valid ARN that identifies
  /// an IAM role. At runtime, DAX will assume this role and use the role's
  /// permissions to access DynamoDB on your behalf
  required final pulumi.Input<String> iamRoleArn,

  /// Specifies the weekly time range for when
  /// maintenance on the cluster is performed. The format is `ddd:hh24:mi-ddd:hh24:mi`
  /// (24H Clock UTC). The minimum maintenance window is a 60 minute period. Example:
  /// `sun:05:00-sun:09:00`
  final pulumi.Input<String?>? maintenanceWindow,

  /// The compute and memory capacity of the nodes. See
  /// [Nodes](http://docs.aws.amazon.com/amazondynamodb/latest/developerguide/DAX.concepts.cluster.html#DAX.concepts.nodes) for supported node types
  required final pulumi.Input<String> nodeType,

  /// ARN of an
  /// SNS topic to send DAX notifications to. Example:
  /// `arn:aws:sns:us-east-1:012345678999:my_sns_topic`
  final pulumi.Input<String?>? notificationTopicArn,

  /// Name of the parameter group to associate
  /// with this DAX cluster
  final pulumi.Input<String?>? parameterGroupName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The number of nodes in the DAX cluster. A
  /// replication factor of 1 will create a single-node cluster, without any read
  /// replicas
  required final pulumi.Input<int> replicationFactor,

  /// One or more VPC security groups associated
  /// with the cluster
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// Encrypt at rest options
  final pulumi.Input<ClusterServerSideEncryption?>? serverSideEncryption,

  /// Name of the subnet group to be used for the
  /// cluster
  final pulumi.Input<String?>? subnetGroupName,

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZones': ?availabilityZones,
      'clusterEndpointEncryptionType': ?clusterEndpointEncryptionType,
      'clusterName': clusterName,
      'description': ?description,
      'iamRoleArn': iamRoleArn,
      'maintenanceWindow': ?maintenanceWindow,
      'nodeType': nodeType,
      'notificationTopicArn': ?notificationTopicArn,
      'parameterGroupName': ?parameterGroupName,
      'region': ?region,
      'replicationFactor': replicationFactor,
      'securityGroupIds': ?securityGroupIds,
      'serverSideEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterServerSideEncryption,
            Map<String, dynamic>
          >(serverSideEncryption, (value) => value.toMap()),
      'subnetGroupName': ?subnetGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZones: pulumi.decodeOptionalInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clusterEndpointEncryptionType: pulumi.decodeOptionalInput(
        map['clusterEndpointEncryptionType'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      iamRoleArn: pulumi.decodeInput(map['iamRoleArn'], pulumi.decodeString),
      maintenanceWindow: pulumi.decodeOptionalInput(
        map['maintenanceWindow'],
        pulumi.decodeString,
      ),
      nodeType: pulumi.decodeInput(map['nodeType'], pulumi.decodeString),
      notificationTopicArn: pulumi.decodeOptionalInput(
        map['notificationTopicArn'],
        pulumi.decodeString,
      ),
      parameterGroupName: pulumi.decodeOptionalInput(
        map['parameterGroupName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicationFactor: pulumi.decodeInput(
        map['replicationFactor'],
        pulumi.decodeInt,
      ),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serverSideEncryption: pulumi.decodeOptionalObjectInput(
        map['serverSideEncryption'],
        ClusterServerSideEncryption.fromMap,
      ),
      subnetGroupName: pulumi.decodeOptionalInput(
        map['subnetGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
