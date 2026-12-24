// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_graph_connection_input_response.dart';
import 'dataflow_graph_connection_output_response.dart';

/// DataflowGraph DataflowGraphNode Connection.
class const DataflowGraphNodeConnectionResponse({
  /// Information about the source node.
  required final pulumi.Input<DataflowGraphConnectionInputResponse> from,

  /// Information about the destination node.
  required final pulumi.Input<DataflowGraphConnectionOutputResponse> to,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'from':
          pulumi.Input.mapInputValue<
            DataflowGraphConnectionInputResponse,
            Map<String, dynamic>
          >(from, (value) => value.toMap()),
      'to':
          pulumi.Input.mapInputValue<
            DataflowGraphConnectionOutputResponse,
            Map<String, dynamic>
          >(to, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      from: pulumi.decodeObjectInput(
        map['from'],
        DataflowGraphConnectionInputResponse.fromMap,
      ),
      to: pulumi.decodeObjectInput(
        map['to'],
        DataflowGraphConnectionOutputResponse.fromMap,
      ),
    );
  }
}
