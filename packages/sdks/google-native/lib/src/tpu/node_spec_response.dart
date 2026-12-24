// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multi_node_params_response.dart';
import 'node_response.dart';

/// Details of the TPU node(s) being requested. Users can request either a single node or multiple nodes. NodeSpec provides the specification for node(s) to be created.
class const NodeSpecResponse({
  /// Optional. Fields to specify in case of multi-node request.
  required final pulumi.Input<MultiNodeParamsResponse> multiNodeParams,

  /// The node.
  required final pulumi.Input<NodeResponse> node,

  /// The unqualified resource name. Should follow the `^[A-Za-z0-9_.~+%-]+$` regex format. This is only specified when requesting a single node. In case of multi-node requests, multi_node_params must be populated instead. It's an error to specify both node_id and multi_node_params.
  required final pulumi.Input<String> nodeId,

  /// The parent resource name.
  required final pulumi.Input<String> parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'multiNodeParams':
          pulumi.Input.mapInputValue<
            MultiNodeParamsResponse,
            Map<String, dynamic>
          >(multiNodeParams, (value) => value.toMap()),
      'node': pulumi.Input.mapInputValue<NodeResponse, Map<String, dynamic>>(
        node,
        (value) => value.toMap(),
      ),
      'nodeId': nodeId,
      'parent': parent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      multiNodeParams: pulumi.decodeObjectInput(
        map['multiNodeParams'],
        MultiNodeParamsResponse.fromMap,
      ),
      node: pulumi.decodeObjectInput(map['node'], NodeResponse.fromMap),
      nodeId: pulumi.decodeInput(map['nodeId'], pulumi.decodeString),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
    );
  }
}
