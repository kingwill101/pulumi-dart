// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_job_definition_node_property_node_range_property.dart';

class const GetJobDefinitionNodeProperty({
  /// Node index for the main node of a multi-node parallel job. This node index value must be fewer than the number of nodes.
  required final pulumi.Input<int> mainNode,

  /// List of node ranges and their properties that are associated with a multi-node parallel job. See `nodeRangeProperties` below.
  required final pulumi.Input<
    List<GetJobDefinitionNodePropertyNodeRangeProperty>
  >
  nodeRangeProperties,

  /// Number of nodes that are associated with a multi-node parallel job.
  required final pulumi.Input<int> numNodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mainNode': mainNode,
      'nodeRangeProperties':
          pulumi.Input.mapInputValue<
            List<GetJobDefinitionNodePropertyNodeRangeProperty>,
            List<Map<String, dynamic>>
          >(
            nodeRangeProperties,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionNodePropertyNodeRangeProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'numNodes': numNodes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mainNode: pulumi.decodeInput(map['mainNode'], pulumi.decodeInt),
      nodeRangeProperties: pulumi.decodeInput(
        map['nodeRangeProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionNodePropertyNodeRangeProperty.fromMap,
        ),
      ),
      numNodes: pulumi.decodeInput(map['numNodes'], pulumi.decodeInt),
    );
  }
}
