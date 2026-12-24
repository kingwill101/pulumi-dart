// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_endpoint_encryption_type_enum_value.dart';
import 'dax_cluster_endpoint.dart';
import 'dax_cluster_notification_configuration.dart';
import 'node.dart';
import 'parameter_group_status.dart';
import 'security_group_membership.dart';
import 'ssedescription.dart';

/// Definition of awsDaxCluster
class const AwsDaxClusterProperties({
  /// &lt;p&gt;The number of nodes in the cluster that are active (i.e., capable of serving requests).&lt;/p&gt;
  final pulumi.Input<int?>? activeNodes,

  /// &lt;p&gt;The Amazon Resource Name (ARN) that uniquely identifies the cluster. &lt;/p&gt;
  final pulumi.Input<String?>? clusterArn,

  /// &lt;p&gt;The endpoint for this DAX cluster, consisting of a DNS name, a port number, and a URL. Applications should use the URL to configure the DAX client to find their cluster.&lt;/p&gt;
  final pulumi.Input<DaxClusterEndpoint?>? clusterDiscoveryEndpoint,

  /// &lt;p&gt;The type of encryption supported by the cluster's endpoint. Values are:&lt;/p&gt; &lt;ul&gt; &lt;li&gt; &lt;p&gt; &lt;code&gt;NONE&lt;/code&gt; for no encryption&lt;/p&gt; &lt;p&gt; &lt;code&gt;TLS&lt;/code&gt; for Transport Layer Security&lt;/p&gt; &lt;/li&gt; &lt;/ul&gt;
  final pulumi.Input<ClusterEndpointEncryptionTypeEnumValue?>?
  clusterEndpointEncryptionType,

  /// &lt;p&gt;The name of the DAX cluster.&lt;/p&gt;
  final pulumi.Input<String?>? clusterName,

  /// &lt;p&gt;The description of the cluster.&lt;/p&gt;
  final pulumi.Input<String?>? description,

  /// &lt;p&gt;A valid Amazon Resource Name (ARN) that identifies an IAM role. At runtime, DAX will assume this role and use the role's permissions to access DynamoDB on your behalf.&lt;/p&gt;
  final pulumi.Input<String?>? iamRoleArn,

  /// &lt;p&gt;A list of nodes to be removed from the cluster.&lt;/p&gt;
  final pulumi.Input<List<String>?>? nodeIdsToRemove,

  /// &lt;p&gt;The node type for the nodes in the cluster. (All nodes in a DAX cluster are of the same type.)&lt;/p&gt;
  final pulumi.Input<String?>? nodeType,

  /// &lt;p&gt;A list of nodes that are currently in the cluster.&lt;/p&gt;
  final pulumi.Input<List<Node>?>? nodes,

  /// &lt;p&gt;Describes a notification topic and its status. Notification topics are used for publishing DAX events to subscribers using Amazon Simple Notification Service (SNS).&lt;/p&gt;
  final pulumi.Input<DaxClusterNotificationConfiguration?>?
  notificationConfiguration,

  /// &lt;p&gt;The parameter group being used by nodes in the cluster.&lt;/p&gt;
  final pulumi.Input<ParameterGroupStatus?>? parameterGroup,

  /// &lt;p&gt;A range of time when maintenance of DAX cluster software will be performed. For example: &lt;code&gt;sun:01:00-sun:09:00&lt;/code&gt;. Cluster maintenance normally takes less than 30 minutes, and is performed automatically within the maintenance window.&lt;/p&gt;
  final pulumi.Input<String?>? preferredMaintenanceWindow,

  /// &lt;p&gt;A list of security groups, and the status of each, for the nodes in the cluster.&lt;/p&gt;
  final pulumi.Input<List<SecurityGroupMembership>?>? securityGroups,

  /// &lt;p&gt;The description of the server-side encryption status on the specified DAX cluster.&lt;/p&gt;
  final pulumi.Input<SSEDescription?>? sseDescription,

  /// &lt;p&gt;The current status of the cluster.&lt;/p&gt;
  final pulumi.Input<String?>? status,

  /// &lt;p&gt;The subnet group where the DAX cluster is running.&lt;/p&gt;
  final pulumi.Input<String?>? subnetGroup,

  /// &lt;p&gt;The total number of nodes in the cluster.&lt;/p&gt;
  final pulumi.Input<int?>? totalNodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeNodes': ?activeNodes,
      'clusterArn': ?clusterArn,
      'clusterDiscoveryEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            DaxClusterEndpoint,
            Map<String, dynamic>
          >(clusterDiscoveryEndpoint, (value) => value.toMap()),
      'clusterEndpointEncryptionType':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterEndpointEncryptionTypeEnumValue,
            Map<String, dynamic>
          >(clusterEndpointEncryptionType, (value) => value.toMap()),
      'clusterName': ?clusterName,
      'description': ?description,
      'iamRoleArn': ?iamRoleArn,
      'nodeIdsToRemove': ?nodeIdsToRemove,
      'nodeType': ?nodeType,
      'nodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<Node>,
            List<Map<String, dynamic>>
          >(
            nodes,
            (value) => pulumi.Input.encodeList<Node, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'notificationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DaxClusterNotificationConfiguration,
            Map<String, dynamic>
          >(notificationConfiguration, (value) => value.toMap()),
      'parameterGroup':
          ?pulumi.Input.mapOptionalInputValue<
            ParameterGroupStatus,
            Map<String, dynamic>
          >(parameterGroup, (value) => value.toMap()),
      'preferredMaintenanceWindow': ?preferredMaintenanceWindow,
      'securityGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecurityGroupMembership>,
            List<Map<String, dynamic>>
          >(
            securityGroups,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityGroupMembership,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sseDescription':
          ?pulumi.Input.mapOptionalInputValue<
            SSEDescription,
            Map<String, dynamic>
          >(sseDescription, (value) => value.toMap()),
      'status': ?status,
      'subnetGroup': ?subnetGroup,
      'totalNodes': ?totalNodes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeNodes: pulumi.decodeOptionalInput(
        map['activeNodes'],
        pulumi.decodeInt,
      ),
      clusterArn: pulumi.decodeOptionalInput(
        map['clusterArn'],
        pulumi.decodeString,
      ),
      clusterDiscoveryEndpoint: pulumi.decodeOptionalObjectInput(
        map['clusterDiscoveryEndpoint'],
        DaxClusterEndpoint.fromMap,
      ),
      clusterEndpointEncryptionType: pulumi.decodeOptionalObjectInput(
        map['clusterEndpointEncryptionType'],
        ClusterEndpointEncryptionTypeEnumValue.fromMap,
      ),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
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
      nodeIdsToRemove: pulumi.decodeOptionalInput(
        map['nodeIdsToRemove'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      nodeType: pulumi.decodeOptionalInput(
        map['nodeType'],
        pulumi.decodeString,
      ),
      nodes: pulumi.decodeOptionalInput(
        map['nodes'],
        (value) => pulumi.decodeObjectList(value, Node.fromMap),
      ),
      notificationConfiguration: pulumi.decodeOptionalObjectInput(
        map['notificationConfiguration'],
        DaxClusterNotificationConfiguration.fromMap,
      ),
      parameterGroup: pulumi.decodeOptionalObjectInput(
        map['parameterGroup'],
        ParameterGroupStatus.fromMap,
      ),
      preferredMaintenanceWindow: pulumi.decodeOptionalInput(
        map['preferredMaintenanceWindow'],
        pulumi.decodeString,
      ),
      securityGroups: pulumi.decodeOptionalInput(
        map['securityGroups'],
        (value) =>
            pulumi.decodeObjectList(value, SecurityGroupMembership.fromMap),
      ),
      sseDescription: pulumi.decodeOptionalObjectInput(
        map['sseDescription'],
        SSEDescription.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      subnetGroup: pulumi.decodeOptionalInput(
        map['subnetGroup'],
        pulumi.decodeString,
      ),
      totalNodes: pulumi.decodeOptionalInput(
        map['totalNodes'],
        pulumi.decodeInt,
      ),
    );
  }
}
