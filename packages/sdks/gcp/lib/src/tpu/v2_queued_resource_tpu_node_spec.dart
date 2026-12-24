// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_queued_resource_tpu_node_spec_node.dart';

class const V2QueuedResourceTpuNodeSpec({
  /// The node.
  /// Structure is documented below.
  required final pulumi.Input<V2QueuedResourceTpuNodeSpecNode> node,

  /// Unqualified node identifier used to identify the node in the project once provisioned.
  final pulumi.Input<String?>? nodeId,

  /// The parent resource name.
  required final pulumi.Input<String> parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'node':
          pulumi.Input.mapInputValue<
            V2QueuedResourceTpuNodeSpecNode,
            Map<String, dynamic>
          >(node, (value) => value.toMap()),
      'nodeId': ?nodeId,
      'parent': parent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      node: pulumi.decodeObjectInput(
        map['node'],
        V2QueuedResourceTpuNodeSpecNode.fromMap,
      ),
      nodeId: pulumi.decodeOptionalInput(map['nodeId'], pulumi.decodeString),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
    );
  }
}
