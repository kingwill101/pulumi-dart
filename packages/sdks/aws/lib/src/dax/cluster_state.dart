// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_node.dart';
import 'cluster_server_side_encryption.dart';

/// Input properties used for looking up and filtering Cluster resources.
class const ClusterState({
  /// The ARN of the DAX cluster
  final pulumi.Input<String?>? arn,

  /// List of Availability Zones in which the
  /// nodes will be created
  final pulumi.Input<List<String>?>? availabilityZones,

  /// The DNS name of the DAX cluster without the port appended
  final pulumi.Input<String?>? clusterAddress,

  /// The type of encryption the
  /// cluster's endpoint should support. Valid values are: `NONE` and `TLS`.
  /// Default value is `NONE`.
  final pulumi.Input<String?>? clusterEndpointEncryptionType,

  /// Group identifier. DAX converts this name to
  /// lowercase
  final pulumi.Input<String?>? clusterName,

  /// The configuration endpoint for this DAX cluster,
  /// consisting of a DNS name and a port number
  final pulumi.Input<String?>? configurationEndpoint,

  /// Description for the cluster
  final pulumi.Input<String?>? description,

  /// Valid ARN that identifies
  /// an IAM role. At runtime, DAX will assume this role and use the role's
  /// permissions to access DynamoDB on your behalf
  final pulumi.Input<String?>? iamRoleArn,

  /// Specifies the weekly time range for when
  /// maintenance on the cluster is performed. The format is `ddd:hh24:mi-ddd:hh24:mi`
  /// (24H Clock UTC). The minimum maintenance window is a 60 minute period. Example:
  /// `sun:05:00-sun:09:00`
  final pulumi.Input<String?>? maintenanceWindow,

  /// The compute and memory capacity of the nodes. See
  /// [Nodes](http://docs.aws.amazon.com/amazondynamodb/latest/developerguide/DAX.concepts.cluster.html#DAX.concepts.nodes) for supported node types
  final pulumi.Input<String?>? nodeType,

  /// List of node objects including `id`, `address`, `port` and
  /// `availabilityZone`. Referenceable e.g., as
  /// `${aws_dax_cluster.test.nodes.0.address}`
  final pulumi.Input<List<ClusterNode>?>? nodes,

  /// ARN of an
  /// SNS topic to send DAX notifications to. Example:
  /// `arn:aws:sns:us-east-1:012345678999:my_sns_topic`
  final pulumi.Input<String?>? notificationTopicArn,

  /// Name of the parameter group to associate
  /// with this DAX cluster
  final pulumi.Input<String?>? parameterGroupName,

  /// The port used by the configuration endpoint
  final pulumi.Input<int?>? port,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The number of nodes in the DAX cluster. A
  /// replication factor of 1 will create a single-node cluster, without any read
  /// replicas
  final pulumi.Input<int?>? replicationFactor,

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

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'availabilityZones': ?availabilityZones,
      'clusterAddress': ?clusterAddress,
      'clusterEndpointEncryptionType': ?clusterEndpointEncryptionType,
      'clusterName': ?clusterName,
      'configurationEndpoint': ?configurationEndpoint,
      'description': ?description,
      'iamRoleArn': ?iamRoleArn,
      'maintenanceWindow': ?maintenanceWindow,
      'nodeType': ?nodeType,
      'nodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterNode>,
            List<Map<String, dynamic>>
          >(
            nodes,
            (value) =>
                pulumi.Input.encodeList<ClusterNode, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'notificationTopicArn': ?notificationTopicArn,
      'parameterGroupName': ?parameterGroupName,
      'port': ?port,
      'region': ?region,
      'replicationFactor': ?replicationFactor,
      'securityGroupIds': ?securityGroupIds,
      'serverSideEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterServerSideEncryption,
            Map<String, dynamic>
          >(serverSideEncryption, (value) => value.toMap()),
      'subnetGroupName': ?subnetGroupName,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      availabilityZones: pulumi.decodeOptionalInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clusterAddress: pulumi.decodeOptionalInput(
        map['clusterAddress'],
        pulumi.decodeString,
      ),
      clusterEndpointEncryptionType: pulumi.decodeOptionalInput(
        map['clusterEndpointEncryptionType'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      configurationEndpoint: pulumi.decodeOptionalInput(
        map['configurationEndpoint'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      iamRoleArn: pulumi.decodeOptionalInput(
        map['iamRoleArn'],
        pulumi.decodeString,
      ),
      maintenanceWindow: pulumi.decodeOptionalInput(
        map['maintenanceWindow'],
        pulumi.decodeString,
      ),
      nodeType: pulumi.decodeOptionalInput(
        map['nodeType'],
        pulumi.decodeString,
      ),
      nodes: pulumi.decodeOptionalInput(
        map['nodes'],
        (value) => pulumi.decodeObjectList(value, ClusterNode.fromMap),
      ),
      notificationTopicArn: pulumi.decodeOptionalInput(
        map['notificationTopicArn'],
        pulumi.decodeString,
      ),
      parameterGroupName: pulumi.decodeOptionalInput(
        map['parameterGroupName'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicationFactor: pulumi.decodeOptionalInput(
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
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
