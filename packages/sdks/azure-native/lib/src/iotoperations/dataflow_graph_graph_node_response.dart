// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_graph_node_graph_settings_response.dart';

/// DataflowGraph graph node properties.
class const DataflowGraphGraphNodeResponse({
  /// Graph configuration.
  required final pulumi.Input<DataflowGraphNodeGraphSettingsResponse>
  graphSettings,

  /// Name of the node.
  required final pulumi.Input<String> name,

  /// DataflowGraph node types.
  /// Expected value is 'Graph'.
  required final pulumi.Input<String> nodeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'graphSettings':
          pulumi.Input.mapInputValue<
            DataflowGraphNodeGraphSettingsResponse,
            Map<String, dynamic>
          >(graphSettings, (value) => value.toMap()),
      'name': name,
      'nodeType': nodeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      graphSettings: pulumi.decodeObjectInput(
        map['graphSettings'],
        DataflowGraphNodeGraphSettingsResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nodeType: pulumi.decodeInput(map['nodeType'], pulumi.decodeString),
    );
  }
}
