// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hadoop_cluster_roles_edge_node.dart';
import 'hadoop_cluster_roles_head_node.dart';
import 'hadoop_cluster_roles_worker_node.dart';
import 'hadoop_cluster_roles_zookeeper_node.dart';

class const HadoopClusterRoles({
  /// A `edgeNode` block as defined below.
  final pulumi.Input<HadoopClusterRolesEdgeNode?>? edgeNode,

  /// A `headNode` block as defined above.
  required final pulumi.Input<HadoopClusterRolesHeadNode> headNode,

  /// A `workerNode` block as defined below.
  required final pulumi.Input<HadoopClusterRolesWorkerNode> workerNode,

  /// A `zookeeperNode` block as defined below.
  required final pulumi.Input<HadoopClusterRolesZookeeperNode> zookeeperNode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edgeNode':
          ?pulumi.Input.mapOptionalInputValue<
            HadoopClusterRolesEdgeNode,
            Map<String, dynamic>
          >(edgeNode, (value) => value.toMap()),
      'headNode':
          pulumi.Input.mapInputValue<
            HadoopClusterRolesHeadNode,
            Map<String, dynamic>
          >(headNode, (value) => value.toMap()),
      'workerNode':
          pulumi.Input.mapInputValue<
            HadoopClusterRolesWorkerNode,
            Map<String, dynamic>
          >(workerNode, (value) => value.toMap()),
      'zookeeperNode':
          pulumi.Input.mapInputValue<
            HadoopClusterRolesZookeeperNode,
            Map<String, dynamic>
          >(zookeeperNode, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edgeNode: pulumi.decodeOptionalObjectInput(
        map['edgeNode'],
        HadoopClusterRolesEdgeNode.fromMap,
      ),
      headNode: pulumi.decodeObjectInput(
        map['headNode'],
        HadoopClusterRolesHeadNode.fromMap,
      ),
      workerNode: pulumi.decodeObjectInput(
        map['workerNode'],
        HadoopClusterRolesWorkerNode.fromMap,
      ),
      zookeeperNode: pulumi.decodeObjectInput(
        map['zookeeperNode'],
        HadoopClusterRolesZookeeperNode.fromMap,
      ),
    );
  }
}
