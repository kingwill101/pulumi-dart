// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hbase_cluster_roles_head_node.dart';
import 'hbase_cluster_roles_worker_node.dart';
import 'hbase_cluster_roles_zookeeper_node.dart';

class const HBaseClusterRoles({
  /// A `headNode` block as defined above.
  required final pulumi.Input<HBaseClusterRolesHeadNode> headNode,

  /// A `workerNode` block as defined below.
  required final pulumi.Input<HBaseClusterRolesWorkerNode> workerNode,

  /// A `zookeeperNode` block as defined below.
  required final pulumi.Input<HBaseClusterRolesZookeeperNode> zookeeperNode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headNode':
          pulumi.Input.mapInputValue<
            HBaseClusterRolesHeadNode,
            Map<String, dynamic>
          >(headNode, (value) => value.toMap()),
      'workerNode':
          pulumi.Input.mapInputValue<
            HBaseClusterRolesWorkerNode,
            Map<String, dynamic>
          >(workerNode, (value) => value.toMap()),
      'zookeeperNode':
          pulumi.Input.mapInputValue<
            HBaseClusterRolesZookeeperNode,
            Map<String, dynamic>
          >(zookeeperNode, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headNode: pulumi.decodeObjectInput(
        map['headNode'],
        HBaseClusterRolesHeadNode.fromMap,
      ),
      workerNode: pulumi.decodeObjectInput(
        map['workerNode'],
        HBaseClusterRolesWorkerNode.fromMap,
      ),
      zookeeperNode: pulumi.decodeObjectInput(
        map['zookeeperNode'],
        HBaseClusterRolesZookeeperNode.fromMap,
      ),
    );
  }
}
