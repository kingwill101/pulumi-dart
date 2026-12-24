// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'interactive_query_cluster_roles_head_node.dart';
import 'interactive_query_cluster_roles_worker_node.dart';
import 'interactive_query_cluster_roles_zookeeper_node.dart';

class const InteractiveQueryClusterRoles({
  /// A `headNode` block as defined above.
  required final pulumi.Input<InteractiveQueryClusterRolesHeadNode> headNode,

  /// A `workerNode` block as defined below.
  required final pulumi.Input<InteractiveQueryClusterRolesWorkerNode>
  workerNode,

  /// A `zookeeperNode` block as defined below.
  required final pulumi.Input<InteractiveQueryClusterRolesZookeeperNode>
  zookeeperNode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headNode':
          pulumi.Input.mapInputValue<
            InteractiveQueryClusterRolesHeadNode,
            Map<String, dynamic>
          >(headNode, (value) => value.toMap()),
      'workerNode':
          pulumi.Input.mapInputValue<
            InteractiveQueryClusterRolesWorkerNode,
            Map<String, dynamic>
          >(workerNode, (value) => value.toMap()),
      'zookeeperNode':
          pulumi.Input.mapInputValue<
            InteractiveQueryClusterRolesZookeeperNode,
            Map<String, dynamic>
          >(zookeeperNode, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headNode: pulumi.decodeObjectInput(
        map['headNode'],
        InteractiveQueryClusterRolesHeadNode.fromMap,
      ),
      workerNode: pulumi.decodeObjectInput(
        map['workerNode'],
        InteractiveQueryClusterRolesWorkerNode.fromMap,
      ),
      zookeeperNode: pulumi.decodeObjectInput(
        map['zookeeperNode'],
        InteractiveQueryClusterRolesZookeeperNode.fromMap,
      ),
    );
  }
}
