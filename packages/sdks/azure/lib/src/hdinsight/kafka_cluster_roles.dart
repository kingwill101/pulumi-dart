// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kafka_cluster_roles_head_node.dart';
import 'kafka_cluster_roles_kafka_management_node.dart';
import 'kafka_cluster_roles_worker_node.dart';
import 'kafka_cluster_roles_zookeeper_node.dart';

class const KafkaClusterRoles({
  /// A `headNode` block as defined above.
  required final pulumi.Input<KafkaClusterRolesHeadNode> headNode,

  /// A `kafkaManagementNode` block as defined below.
  ///
  /// &gt; **Note:** This property has been deprecated and will be removed in version 4.0.
  final pulumi.Input<KafkaClusterRolesKafkaManagementNode?>?
  kafkaManagementNode,

  /// A `workerNode` block as defined below.
  required final pulumi.Input<KafkaClusterRolesWorkerNode> workerNode,

  /// A `zookeeperNode` block as defined below.
  required final pulumi.Input<KafkaClusterRolesZookeeperNode> zookeeperNode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headNode':
          pulumi.Input.mapInputValue<
            KafkaClusterRolesHeadNode,
            Map<String, dynamic>
          >(headNode, (value) => value.toMap()),
      'kafkaManagementNode':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaClusterRolesKafkaManagementNode,
            Map<String, dynamic>
          >(kafkaManagementNode, (value) => value.toMap()),
      'workerNode':
          pulumi.Input.mapInputValue<
            KafkaClusterRolesWorkerNode,
            Map<String, dynamic>
          >(workerNode, (value) => value.toMap()),
      'zookeeperNode':
          pulumi.Input.mapInputValue<
            KafkaClusterRolesZookeeperNode,
            Map<String, dynamic>
          >(zookeeperNode, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headNode: pulumi.decodeObjectInput(
        map['headNode'],
        KafkaClusterRolesHeadNode.fromMap,
      ),
      kafkaManagementNode: pulumi.decodeOptionalObjectInput(
        map['kafkaManagementNode'],
        KafkaClusterRolesKafkaManagementNode.fromMap,
      ),
      workerNode: pulumi.decodeObjectInput(
        map['workerNode'],
        KafkaClusterRolesWorkerNode.fromMap,
      ),
      zookeeperNode: pulumi.decodeObjectInput(
        map['zookeeperNode'],
        KafkaClusterRolesZookeeperNode.fromMap,
      ),
    );
  }
}
