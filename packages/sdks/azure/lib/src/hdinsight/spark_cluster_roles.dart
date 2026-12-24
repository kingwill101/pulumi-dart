// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spark_cluster_roles_head_node.dart';
import 'spark_cluster_roles_worker_node.dart';
import 'spark_cluster_roles_zookeeper_node.dart';

class const SparkClusterRoles({
  /// A `headNode` block as defined above.
  required final pulumi.Input<SparkClusterRolesHeadNode> headNode,

  /// A `workerNode` block as defined below.
  required final pulumi.Input<SparkClusterRolesWorkerNode> workerNode,

  /// A `zookeeperNode` block as defined below.
  required final pulumi.Input<SparkClusterRolesZookeeperNode> zookeeperNode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headNode':
          pulumi.Input.mapInputValue<
            SparkClusterRolesHeadNode,
            Map<String, dynamic>
          >(headNode, (value) => value.toMap()),
      'workerNode':
          pulumi.Input.mapInputValue<
            SparkClusterRolesWorkerNode,
            Map<String, dynamic>
          >(workerNode, (value) => value.toMap()),
      'zookeeperNode':
          pulumi.Input.mapInputValue<
            SparkClusterRolesZookeeperNode,
            Map<String, dynamic>
          >(zookeeperNode, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headNode: pulumi.decodeObjectInput(
        map['headNode'],
        SparkClusterRolesHeadNode.fromMap,
      ),
      workerNode: pulumi.decodeObjectInput(
        map['workerNode'],
        SparkClusterRolesWorkerNode.fromMap,
      ),
      zookeeperNode: pulumi.decodeObjectInput(
        map['zookeeperNode'],
        SparkClusterRolesZookeeperNode.fromMap,
      ),
    );
  }
}
