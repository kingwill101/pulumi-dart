// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_graph_connection_input.dart';
import 'dataflow_graph_connection_output.dart';

/// DataflowGraph DataflowGraphNode Connection.
class const DataflowGraphNodeConnection({
  /// Information about the source node.
  required final pulumi.Input<DataflowGraphConnectionInput> from,

  /// Information about the destination node.
  required final pulumi.Input<DataflowGraphConnectionOutput> to,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'from':
          pulumi.Input.mapInputValue<
            DataflowGraphConnectionInput,
            Map<String, dynamic>
          >(from, (value) => value.toMap()),
      'to':
          pulumi.Input.mapInputValue<
            DataflowGraphConnectionOutput,
            Map<String, dynamic>
          >(to, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      from: pulumi.decodeObjectInput(
        map['from'],
        DataflowGraphConnectionInput.fromMap,
      ),
      to: pulumi.decodeObjectInput(
        map['to'],
        DataflowGraphConnectionOutput.fromMap,
      ),
    );
  }
}
