// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_job_definition_node_property_node_range_property_container.dart';

class const GetJobDefinitionNodePropertyNodeRangeProperty({
  /// Container details for the node range. See `container` below.
  required final pulumi.Input<
    List<GetJobDefinitionNodePropertyNodeRangePropertyContainer>
  >
  containers,

  /// Range of nodes, using node index values. A range of 0:3 indicates nodes with index values of 0 through 3.
  required final pulumi.Input<String> targetNodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containers':
          pulumi.Input.mapInputValue<
            List<GetJobDefinitionNodePropertyNodeRangePropertyContainer>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionNodePropertyNodeRangePropertyContainer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetNodes': targetNodes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containers: pulumi.decodeInput(
        map['containers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionNodePropertyNodeRangePropertyContainer.fromMap,
        ),
      ),
      targetNodes: pulumi.decodeInput(map['targetNodes'], pulumi.decodeString),
    );
  }
}
